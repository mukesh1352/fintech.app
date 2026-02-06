import 'package:flutter/cupertino.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Fincheck'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: const [
            _ContentBox(
              color: CupertinoColors.systemBlue,
              text: 'Verify Cheque',
            ),
            _ContentBox(
              color: CupertinoColors.systemGreen,
              text: 'Scan Image',
            ),
            _ContentBox(
              color: CupertinoColors.systemOrange,
              text: 'Results',
            ),
          ],
        ),
      ),
    );
  }
}

class StarredScreen extends StatelessWidget {
  const StarredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Starred'),
      ),
      child: Center(
        child: Text('Saved / Starred items'),
      ),
    );
  }
}

class _ContentBox extends StatelessWidget {
  final Color color;
  final String text;

  const _ContentBox({
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      margin: const EdgeInsets.only(bottom: 12),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: CupertinoColors.white,
          fontSize: 18,
        ),
      ),
    );
  }
}
