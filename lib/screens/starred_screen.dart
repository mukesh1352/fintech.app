import 'package:flutter/cupertino.dart';

class StarredScreen extends StatelessWidget {
  const StarredScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Starred'),
      ),
      child: Center(
        child: Text('Saved checks will appear here'),
      ),
    );
  }
}
