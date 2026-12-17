import 'dart:math';

import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';
import 'package:wordle_app/wordle/models/letter_model.dart';
import 'package:wordle_app/wordle/models/word_model.dart';
import 'package:wordle_app/wordle/widgets/board_tile.dart';

class Board extends StatelessWidget {
  const Board({Key? key, required this.board, required this.flipCardKeys})
    : super(key: key);
  final List<Word> board;
  final List<List<GlobalKey<FlipCardState>>> flipCardKeys;

  static const double _maxTileSize = 64;
  static const double _tileMargin = 6; // 3 on each side, see BoardTile

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = board.first.letters.length;
        final widthBased = (constraints.maxWidth - 32) / columns - _tileMargin;
        final heightBased = constraints.hasBoundedHeight
            ? constraints.maxHeight / board.length - _tileMargin
            : _maxTileSize;
        final tileSize = max(32.0, min(_maxTileSize, min(widthBased, heightBased)));

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:
              board
                  .asMap()
                  .map(
                    (i, word) => MapEntry(
                      i,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:
                            word.letters
                                .asMap()
                                .map(
                                  (j, letter) => MapEntry(
                                    j,
                                    FlipCard(
                                      key: flipCardKeys[i][j],
                                      flipOnTouch: false,
                                      direction: FlipDirection.VERTICAL,
                                      front: BoardTile(
                                        size: tileSize,
                                        letter: Letter(
                                          val: letter.val,
                                          status: LetterStatus.initial,
                                        ),
                                      ),
                                      back: BoardTile(
                                        size: tileSize,
                                        letter: letter,
                                      ),
                                    ),
                                  ),
                                )
                                .values
                                .toList(),
                      ),
                    ),
                  )
                  .values
                  .toList(),
        );
      },
    );
  }
}
