import 'dart:math' as math;
import '../models/sudoku_board.dart';
import 'sudoku_solver.dart';

/// Générateur simple: remplit une grille complète puis enlève des cases selon la difficulté.
class SudokuGenerator {
  final math.Random _random = math.Random();

  SudokuBoard generate({String difficulty = 'easy'}) {
    // Étape 1: générer une solution complète
    final full = _generateFullSolution();

    // Étape 2: creuser des cases selon la difficulté
    int toRemove;
    switch (difficulty) {
      case 'hard':
        toRemove = 55; // plus de trous
        break;
      case 'medium':
        toRemove = 45;
        break;
      case 'easy':
      default:
        toRemove = 35;
    }
    final puzzle = _digHoles(full, toRemove);
    return SudokuBoard(puzzle);
  }

  List<List<int>> _generateFullSolution() {
    // Part de grille vide
    final board = SudokuBoard(List.generate(9, (_) => List.filled(9, 0)));
    // Pré-remplir la diagonale des blocs 3x3 pour accélérer
    for (int d = 0; d < 9; d += 3) {
      _fillBox(board, d, d);
    }
    SudokuSolver().solve(board);
    return List.generate(9, (r) => List<int>.from(board.grid[r]));
  }

  void _fillBox(SudokuBoard board, int br, int bc) {
    final nums = List<int>.generate(9, (i) => i + 1)..shuffle(_random);
    int idx = 0;
    for (int r = br; r < br + 3; r++) {
      for (int c = bc; c < bc + 3; c++) {
        board.setCell(r, c, nums[idx++]);
      }
    }
  }

  List<List<int>> _digHoles(List<List<int>> full, int holes) {
    final puzzle = List.generate(9, (r) => List<int>.from(full[r]));
    int removed = 0;
    while (removed < holes) {
      final r = _random.nextInt(9);
      final c = _random.nextInt(9);
      if (puzzle[r][c] == 0) continue;
      puzzle[r][c] = 0;

      // Optionnel: garantir unicité en tentant une deuxième solution (simplifié)
      // Pour rester performant, on ne vérifie pas strictement l'unicité ici.
      removed++;
    }
    return puzzle;
  }
}
