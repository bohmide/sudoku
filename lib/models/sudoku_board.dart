/// Modèle représentant une grille de Sudoku 9x9.
/// - `grid` contient les valeurs (0 = vide)
/// - `fixed` indique les cases données de départ (non modifiables)
class SudokuBoard {
  SudokuBoard(List<List<int>> initial)
    : grid = List.generate(9, (r) => List<int>.from(initial[r])),
      fixed = List.generate(
        9,
        (r) => List.generate(9, (c) => initial[r][c] != 0),
      );

  final List<List<int>> grid;
  final List<List<bool>> fixed;

  /// Place une valeur si la case n'est pas fixe.
  void setCell(int row, int col, int value) {
    if (fixed[row][col]) return;
    grid[row][col] = value;
  }

  /// Efface une valeur si la case n'est pas fixe.
  void clearCell(int row, int col) {
    if (fixed[row][col]) return;
    grid[row][col] = 0;
  }

  /// Vérifie si une valeur peut être placée sans conflit (ligne/colonne/bloc).
  bool isValidPlacement(int row, int col, int value) {
    if (value < 1 || value > 9) return false;
    if (grid[row][col] != 0 && grid[row][col] == value) return true;

    // Ligne
    for (int c = 0; c < 9; c++) {
      if (c != col && grid[row][c] == value) return false;
    }
    // Colonne
    for (int r = 0; r < 9; r++) {
      if (r != row && grid[r][col] == value) return false;
    }
    // Bloc 3x3
    final br = (row ~/ 3) * 3;
    final bc = (col ~/ 3) * 3;
    for (int r = br; r < br + 3; r++) {
      for (int c = bc; c < bc + 3; c++) {
        if ((r != row || c != col) && grid[r][c] == value) return false;
      }
    }
    return true;
  }

  /// Vrai si toutes les cases sont non nulles/zero.
  bool isComplete() {
    for (final row in grid) {
      for (final v in row) {
        if (v == 0) return false;
      }
    }
    return true;
  }

  /// Clone profond de la grille.
  SudokuBoard clone() {
    final cloned = SudokuBoard(
      List.generate(9, (r) => List<int>.from(grid[r])),
    );
    // Recalcule fixed en fonction des valeurs non nulles du clone d'origine
    for (int r = 0; r < 9; r++) {
      for (int c = 0; c < 9; c++) {
        cloned.fixed[r][c] = fixed[r][c];
      }
    }
    return cloned;
  }
}
