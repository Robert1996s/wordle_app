import 'dart:math';

import 'package:flutter/material.dart';
import 'package:wordle_app/app/app_colors.dart';
import 'package:wordle_app/wordle/models/letter_model.dart';

const _qwerty = [
  ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P'],
  ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L'],
  ['ENTER', 'Z', 'X', 'C', 'V', 'B', 'N', 'M', 'DEL'],
];

class Keyboard extends StatelessWidget {
  const Keyboard({
    Key? key,
    required this.onKeyTapped,
    required this.onDeleteTapped,
    required this.onEnterTapped,
    required this.letters,
  }) : super(key: key);
  final void Function(String) onKeyTapped;
  final VoidCallback onDeleteTapped;
  final VoidCallback onEnterTapped;
  final Set<Letter> letters;

  static const double _keyMargin = 4; // 2 on each side, see _KeyboardButton
  static const double _horizontalPadding = 8;
  static const double _maxKeyWidth = 46;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // The widest row (row 1) has 10 keys. Row 3 has ENTER and DEL at
        // 1.5x width plus 7 letters, which is also 10 units wide.
        final available = constraints.maxWidth - _horizontalPadding * 2;
        final keyWidth = min(_maxKeyWidth, available / 10 - _keyMargin);
        final keyHeight = max(44.0, keyWidth * 1.35);

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: _horizontalPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children:
                _qwerty
                    .map(
                      (keyRow) => Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:
                            keyRow.map((letter) {
                              if (letter == 'DEL') {
                                return _KeyboardButton.delete(
                                  onTap: onDeleteTapped,
                                  width: keyWidth * 1.5 + _keyMargin / 2,
                                  height: keyHeight,
                                );
                              }
                              if (letter == 'ENTER') {
                                return _KeyboardButton.enter(
                                  onTap: onEnterTapped,
                                  width: keyWidth * 1.5 + _keyMargin / 2,
                                  height: keyHeight,
                                );
                              }
                              final letterKey = letters.firstWhere(
                                (e) => e.val == letter,
                                orElse: () => Letter.empty(),
                              );
                              return _KeyboardButton(
                                onTap: () => onKeyTapped(letter),
                                letter: letter,
                                width: keyWidth,
                                height: keyHeight,
                                backgroundColor:
                                    letterKey != Letter.empty()
                                        ? letterKey.backgroundColor
                                        : keyDefaultColor,
                              );
                            }).toList(),
                      ),
                    )
                    .toList(),
          ),
        );
      },
    );
  }
}

class _KeyboardButton extends StatelessWidget {
  const _KeyboardButton({
    Key? key,
    required this.height,
    required this.width,
    required this.onTap,
    required this.backgroundColor,
    required this.letter,
    this.fontSize = 18,
  }) : super(key: key);

  factory _KeyboardButton.delete({
    required VoidCallback onTap,
    required double width,
    required double height,
  }) => _KeyboardButton(
    width: width,
    height: height,
    onTap: onTap,
    backgroundColor: keyDefaultColor,
    letter: 'DEL',
    fontSize: 13,
  );

  factory _KeyboardButton.enter({
    required VoidCallback onTap,
    required double width,
    required double height,
  }) => _KeyboardButton(
    width: width,
    height: height,
    onTap: onTap,
    backgroundColor: keyDefaultColor,
    letter: 'ENTER',
    fontSize: 12,
  );

  final double height;
  final double width;
  final VoidCallback onTap;
  final Color backgroundColor;
  final String letter;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 2.0),
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: height,
            width: width,
            alignment: Alignment.center,
            child: Text(
              letter,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
