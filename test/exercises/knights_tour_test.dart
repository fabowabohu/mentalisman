import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mentalisman/src/exercises/knights_tour/knights_tour.dart';

void main() {
  int sq(String name) =>
      (8 - int.parse(name[1])) * 8 + name.codeUnitAt(0) - 0x61;

  test('square names', () {
    expect(KnightsTour.squareName(0), 'a8');
    expect(KnightsTour.squareName(63), 'h1');
    expect(KnightsTour.squareName(sq('e4')), 'e4');
  });

  test('knight moves do not wrap around the board edge', () {
    expect(KnightsTour(sq('a1')).openMoves.map(KnightsTour.squareName), [
      'b3',
      'c2',
    ]);
    expect(KnightsTour(sq('d4')).openMoves, hasLength(8));
    expect(KnightsTour.isKnightMove(sq('h4'), sq('a3')), isFalse);
    expect(KnightsTour.isKnightMove(sq('e4'), sq('e4')), isFalse);
  });

  test('rejects illegal and visited squares without moving', () {
    final t = KnightsTour(sq('a1'));
    expect(t.move(sq('a2')), TourMove.illegal);
    expect(t.move(sq('b3')), TourMove.ok);
    expect(t.move(sq('a1')), TourMove.visited);
    expect(t.current, sq('b3'));
    expect(t.visitedCount, 2);
  });

  test('undo keeps the start and frees the square', () {
    final t = KnightsTour(sq('a1'))..move(sq('b3'));
    expect(t.undo(), isTrue);
    expect(t.undo(), isFalse);
    expect(t.path, [sq('a1')]);
    expect(t.move(sq('b3')), TourMove.ok);
  });

  test('detects a dead end', () {
    // a1 is entered via c2 after b3 was used up.
    final t = KnightsTour(sq('b3'));
    for (final s in ['d4', 'c2']) {
      expect(t.move(sq(s)), TourMove.ok);
      expect(t.isDeadEnd, isFalse);
    }
    expect(t.move(sq('a1')), TourMove.ok);
    expect(t.isDeadEnd, isTrue);
    t.undo();
    expect(t.isDeadEnd, isFalse);
  });

  test('the solution is a complete tour from every start', () {
    for (var start = 0; start < KnightsTour.squares; start++) {
      final solution = KnightsTour.solutionFrom(start);
      final t = KnightsTour(start);
      expect(solution.first, start);
      for (final s in solution.skip(1)) {
        expect(t.move(s), TourMove.ok);
      }
      expect(t.isComplete, isTrue);
      expect(t.isDeadEnd, isFalse);
    }
  });

  test('the explanations teach exactly this tour', () {
    for (final lang in ['de', 'en', 'fr', 'es']) {
      final text = File('assets/learn/knights-tour/$lang.md')
          .readAsStringSync();
      final table = [
        for (final row in RegExp(
          r'^\| \*\*\d\*\* \|(.*)\|$',
          multiLine: true,
        ).allMatches(text))
          ...row[1]!.split('|').map((c) => int.parse(c.trim())),
      ];
      expect(table, [
        for (var s = 0; s < 64; s++) KnightsTour.closedTour.indexOf(s) + 1,
      ], reason: lang);
      final list = [
        for (final row in RegExp(
          r'^- \*\*[LEPA] ?:\*\*(.*)$',
          multiLine: true,
        ).allMatches(text))
          ...RegExp('[a-h][1-8]').allMatches(row[1]!).map((m) => sq(m[0]!)),
      ];
      expect(list, KnightsTour.closedTour, reason: lang);
    }
  });
}
