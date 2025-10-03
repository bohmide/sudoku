import '../models/sudoku_board.dart';

/// Service de résolution/validation de Sudoku via backtracking.
class SudokuSolver {
  bool solve(SudokuBoard board) {
    final pos = _findEmpty(board);
    if (pos == null) return true; // résolu
    final row = pos[0], col = pos[1];
    for (int n = 1; n <= 9; n++) {
      if (board.isValidPlacement(row, col, n)) {
        board.setCell(row, col, n);
        if (solve(board)) return true;
        board.clearCell(row, col);
      }
    }
    return false;
  }

  /// Retourne une copie résolue de la grille si une solution existe, sinon null.
  SudokuBoard? solvedCopy(SudokuBoard board) {
    final clone = board.clone();
    final ok = solve(clone);
    return ok ? clone : null;
  }

  /// Vérifie qu'aucune contrainte n'est violée.
  bool isBoardConsistent(SudokuBoard board) {
    // Check rows and cols
    for (int i = 0; i < 9; i++) {
      if (!_noDuplicates(board.grid[i])) return false;
      final col = [for (int r = 0; r < 9; r++) board.grid[r][i]];
      if (!_noDuplicates(col)) return false;
    }
    // Check 3x3 boxes
    for (int br = 0; br < 9; br += 3) {
      for (int bc = 0; bc < 9; bc += 3) {
        final box = <int>[];
        for (int r = br; r < br + 3; r++) {
          for (int c = bc; c < bc + 3; c++) {
            box.add(board.grid[r][c]);
          }
        }
        if (!_noDuplicates(box)) return false;
      }
    }
    return true;
  }

  List<int>? _findEmpty(SudokuBoard board) {
    for (int r = 0; r < 9; r++) {
      for (int c = 0; c < 9; c++) {
        if (board.grid[r][c] == 0) return [r, c];
      }
    }
    return null;
  }

  bool _noDuplicates(List<int> values) {
    final seen = <int>{};
    for (final v in values) {
      if (v == 0) continue;
      if (seen.contains(v)) return false;
      seen.add(v);
    }
    return true;
  }
}
