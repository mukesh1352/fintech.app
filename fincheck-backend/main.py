from fastapi import FastAPI, HTTPException, Depends
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
from pydantic import BaseModel, EmailStr
from motor.motor_asyncio import AsyncIOMotorClient
from passlib.context import CryptContext
from jose import jwt, JWTError
from datetime import datetime, timedelta
from bson import ObjectId
from dotenv import load_dotenv
import os

# ---------------- LOAD ENV ----------------
load_dotenv()

# ---------------- APP ----------------
app = FastAPI(title="Fincheck Auth API")

# ---------------- DATABASE ----------------
MONGO_URI = os.getenv("MONGO_URI")
if not MONGO_URI:
    raise RuntimeError("MONGO_URI not set in .env")

client = AsyncIOMotorClient(MONGO_URI)
db = client["fintech-auth"]
users = db["users"]

# ---------------- SECURITY ----------------
SECRET_KEY = os.getenv("SECRET_KEY")
if not SECRET_KEY:
    raise RuntimeError("SECRET_KEY not set in .env")

ALGORITHM = "HS256"
ACCESS_TOKEN_EXPIRE_MINUTES = int(
    os.getenv("ACCESS_TOKEN_EXPIRE_MINUTES", "60")
)

security = HTTPBearer()

pwd_context = CryptContext(
    schemes=["bcrypt"],
    deprecated="auto"
)

# ---------------- HELPERS ----------------
def hash_password(password: str) -> str:
    password = password.encode("utf-8")[:72]  # bcrypt limit
    return pwd_context.hash(password)

def verify_password(password: str, hashed_password: str) -> bool:
    password = password.encode("utf-8")[:72]
    return pwd_context.verify(password, hashed_password)

def create_access_token(data: dict):
    payload = data.copy()
    expire = datetime.utcnow() + timedelta(minutes=ACCESS_TOKEN_EXPIRE_MINUTES)
    payload.update({"exp": expire})
    return jwt.encode(payload, SECRET_KEY, algorithm=ALGORITHM)

def decode_token(
    credentials: HTTPAuthorizationCredentials = Depends(security),
):
    token = credentials.credentials
    try:
        return jwt.decode(token, SECRET_KEY, algorithms=[ALGORITHM])
    except JWTError:
        raise HTTPException(status_code=401, detail="Invalid or expired token")

# ---------------- MODELS ----------------
class SignupRequest(BaseModel):
    name: str
    email: EmailStr
    password: str

class LoginRequest(BaseModel):
    email: EmailStr
    password: str

class TokenResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"

# ---------------- ROUTES ----------------
@app.post("/signup")
async def signup(data: SignupRequest):
    if await users.find_one({"email": data.email.lower()}):
        raise HTTPException(status_code=400, detail="Email already registered")

    if len(data.password) < 6:
        raise HTTPException(status_code=400, detail="Password too short")

    await users.insert_one({
        "name": data.name.strip(),
        "email": data.email.lower().strip(),
        "password": hash_password(data.password),
        "created_at": datetime.utcnow(),
    })

    return {"message": "User registered successfully"}

@app.post("/login", response_model=TokenResponse)
async def login(data: LoginRequest):
    user = await users.find_one({"email": data.email.lower().strip()})

    if not user or not verify_password(data.password, user["password"]):
        raise HTTPException(status_code=401, detail="Invalid credentials")

    token = create_access_token({
        "sub": str(user["_id"]),
        "email": user["email"],
    })

    return {
        "access_token": token,
        "token_type": "bearer",
    }

@app.get("/me")
async def get_profile(payload: dict = Depends(decode_token)):
    user_id = payload.get("sub")

    user = await users.find_one(
        {"_id": ObjectId(user_id)},
        {"password": 0},
    )

    if not user:
        raise HTTPException(status_code=404, detail="User not found")

    user["_id"] = str(user["_id"])
    return user
