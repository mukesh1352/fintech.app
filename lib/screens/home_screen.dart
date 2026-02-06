import 'package:flutter/cupertino.dart';
import '../services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await AuthService.logout();

    // Clear navigation stack and go back to login
    Navigator.pushNamedAndRemoveUntil(
      context,
      "/login",
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text('Fincheck'),

        // ✅ LOGOUT BUTTON (top-right)
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            showCupertinoDialog(
              context: context,
              builder: (_) => CupertinoAlertDialog(
                title: const Text('Logout'),
                content: const Text('Are you sure you want to logout?'),
                actions: [
                  CupertinoDialogAction(
                    child: const Text('Cancel'),
                    onPressed: () => Navigator.pop(context),
                  ),
                  CupertinoDialogAction(
                    isDestructiveAction: true,
                    child: const Text('Logout'),
                    onPressed: () {
                      Navigator.pop(context);
                      _logout(context);
                    },
                  ),
                ],
              ),
            );
          },
          child: const Text(
            'Logout',
            style: TextStyle(
              color: CupertinoColors.systemRed,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),

      // ================= CONTENT (UNCHANGED) =================
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ================= HERO =================
              const Text(
                'Efficient CNN Model Compression Analysis',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Convolutional Neural Networks (CNNs) achieve state-of-the-art '
                'performance in image recognition tasks. However, their high '
                'computational and memory requirements often make deployment '
                'challenging on resource-constrained devices.',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 32),

              // ================= PROJECT OVERVIEW =================
              const Text(
                'Project Overview',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Several model compression techniques—such as pruning, '
                'quantization, low-rank factorization, knowledge distillation, '
                'and weight sharing—have been proposed to reduce model complexity.',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 10),
              const Text(
                'This project evaluates these five techniques using a standard '
                'CNN trained on the MNIST dataset, focusing on efficiency versus '
                'reliability trade-offs.',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 32),

              // ================= EVALUATION =================
              const Text(
                'Evaluation Criteria',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              ...[
                'Model accuracy on clean inputs',
                'Inference time performance',
                'Model size and memory footprint',
                'Robustness against noisy inputs',
              ].map(
                (item) => Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemGrey6,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    item,
                    style: const TextStyle(fontSize: 15),
                  ),
                ),
              ),

              const SizedBox(height: 8),
              const Text(
                'In addition to clean datasets, noise-added datasets are used '
                'to evaluate robustness based on accuracy and inference time.',
                style: TextStyle(fontSize: 15),
              ),

              const SizedBox(height: 32),

              // ================= OBJECTIVE =================
              const Text(
                'Objective',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'The study provides insights into the trade-offs between '
                'computational efficiency and predictive reliability for '
                'deployment in resource-constrained environments.',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 32),

              // ================= TEAM =================
              const Text(
                'Team Members',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              ...[
                {'name': 'Sai Vikas', 'id': 'CB.EN.U4CSE22363'},
                {'name': 'Albert', 'id': 'CB.EN.U4CSE22505'},
                {'name': 'Rathna', 'id': 'CB.EN.U4CSE22526'},
                {'name': 'Mukesh', 'id': 'CB.EN.U4CSE22531'},
              ].map(
                (member) => Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: CupertinoColors.systemGrey4,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        member['name']!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        member['id']!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: CupertinoColors.systemGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
