import 'dart:math';

import 'package:flutter/material.dart';

class Dice extends StatefulWidget {
  const Dice({super.key});

  @override
  State<Dice> createState() => _DiceState();
}

class _DiceState extends State<Dice> {
  int _diceSideCount = 6;
  static const int _virtualItemCount = 1000;
  static const int _initialItem = 500;

  late final FixedExtentScrollController _controller;

  bool _rolling = false;

  @override
  void initState() {
    super.initState();

    _controller = FixedExtentScrollController(initialItem: _initialItem);
  }

  Future<void> _onRoll() async {
    if (_rolling) return;

    _rolling = true;

    final random = Random();

    final current = _controller.selectedItem;

    final result = random.nextInt(_diceSideCount);

    // Roll between 15 and 25 faces before stopping
    final extraRolls = random.nextInt(10) + 15;

    // Current displayed face
    final currentFace = current % _diceSideCount;

    // Offset needed to land on result
    final offset =
        (result -
            ((currentFace + extraRolls) % _diceSideCount) +
            _diceSideCount) %
        _diceSideCount;

    final target = current + extraRolls + offset;

    await _controller.animateToItem(
      target,
      duration: const Duration(milliseconds: 1800),
      curve: Curves.easeOutCubic,
    );

    _rolling = false;
  }

  _onDiceNumberPressed() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Text(
                'Select Dice',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 20,
                runSpacing: 10,
                children: [
                  for (int i = 4; i <= 20; i += 2)
                    ChoiceChip(
                      label: Text('D$i'),
                      onSelected: (value) {
                        setState(() {
                          _diceSideCount = i;
                        });
                      },
                      selected: i == _diceSideCount,
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: _onRoll,
            child: RotatedBox(
              quarterTurns: -1,
              child: ListWheelScrollView.useDelegate(
                controller: _controller,
                physics: const NeverScrollableScrollPhysics(),
                itemExtent: MediaQuery.of(context).size.width,
                diameterRatio: 100,
                perspective: 0.001,
                childDelegate: ListWheelChildBuilderDelegate(
                  childCount: _virtualItemCount,
                  builder: (context, index) {
                    final number = (index % _diceSideCount) + 1;
                    return _buildDiceFace(number);
                  },
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 40,
          right: 40,
          child: GestureDetector(
            onTap: _onDiceNumberPressed,
            child: Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Icon(Icons.casino_rounded, color: Colors.white, size: 28),
                  const SizedBox(width: 4),
                  Text(
                    'D$_diceSideCount',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDiceFace(int number) {
    final size = MediaQuery.of(context).size.height / number;

    final faceColor = Color((Random(number).nextInt(0xFFFFFF)) | 0xFF000000);

    return RotatedBox(
      quarterTurns: 1,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        alignment: Alignment.center,
        decoration: BoxDecoration(color: faceColor),
        child: Wrap(
          alignment: WrapAlignment.center,
          children: List.generate(number, (index) {
            return SizedBox(
              width: size,
              height: size,
              child: const Center(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: SizedBox(width: 50, height: 50),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
