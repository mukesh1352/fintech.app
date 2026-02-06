import 'package:flutter/material.dart';

class DualScrollbar extends StatefulWidget {
  const DualScrollbar({super.key});

  @override
  State<DualScrollbar> createState() => _DualScrollbarState();
}

class _DualScrollbarState extends State<DualScrollbar> {
  final ScrollController _leftController = ScrollController();
  final ScrollController _rightController = ScrollController();

  @override
  void dispose() {
    _leftController.dispose();
    _rightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Row(
          children: [
            // LEFT LIST
            SizedBox(
              width: constraints.maxWidth / 2,
              child: Scrollbar(
                thumbVisibility: true,
                controller: _leftController,
                child: ListView.builder(
                  controller: _leftController,
                  itemCount: 50,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        'Left list item $index',
                        style: const TextStyle(fontSize: 16),
                      ),
                    );
                  },
                ),
              ),
            ),

            // RIGHT LIST
            SizedBox(
              width: constraints.maxWidth / 2,
              child: Scrollbar(
                thumbVisibility: true,
                controller: _rightController,
                child: ListView.builder(
                  controller: _rightController,
                  itemCount: 50,
                  itemBuilder: (context, index) {
                    return Container(
                      height: 50,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      color: index.isEven
                          ? Colors.blue.shade100
                          : Colors.green.shade100,
                      child: Text('Right list item $index'),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
