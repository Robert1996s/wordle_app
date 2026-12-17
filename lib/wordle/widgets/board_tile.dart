import 'package:flutter/material.dart';
import 'package:wordle_app/app/app_colors.dart';
import 'package:wordle_app/wordle/models/letter_model.dart';

class BoardTile extends StatelessWidget {
  const BoardTile({Key? key, required this.letter, this.size = 56})
    : super(key: key);

  final Letter letter;
  final double size;

  Color get _borderColor {
    if (letter.status != LetterStatus.initial) return Colors.transparent;
    return letter.val.isEmpty ? emptyTileBorderColor : filledTileBorderColor;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(3),
      height: size,
      width: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: letter.backgroundColor,
        border: Border.all(color: _borderColor, width: 2),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        letter.val,
        style: TextStyle(
          fontSize: size * 0.55,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
