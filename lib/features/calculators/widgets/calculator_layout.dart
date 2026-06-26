import 'package:flutter/material.dart';

class CalculatorLayout extends StatelessWidget {
  final List<String> history;
  final Widget body;
  const CalculatorLayout({
    super.key,
    this.history = const [],
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Flexible(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.withAlpha(125),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(width: 6, color: Colors.grey.shade800),
                ),
                child: ListView(
                  reverse: true,
                  children: history.reversed
                      .map(
                        (item) => Text(
                          item,
                          style: TextStyle(fontSize: 20, color: Colors.white),
                          textAlign: TextAlign.end,
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Flexible(flex: 3, child: Center(child: body)),
          ],
        ),
      ),
    );
  }
}
