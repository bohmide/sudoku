import 'package:flutter/material.dart';
import '../models/sudoku_board.dart';

/// Affiche une grille 9x9 avec bordures épaisses pour les blocs 3x3.
class SudokuGrid extends StatelessWidget {
  const SudokuGrid({
    super.key,
    required this.board,
    required this.onCellTap,
    this.selectedRow,
    this.selectedCol,
    this.checkStates,
  });

  final SudokuBoard board;
  final void Function(int row, int col) onCellTap;
  final int? selectedRow;
  final int? selectedCol;
  // -1 = incorrect, 0 = neutre, 1 = correct
  final List<List<int>>? checkStates;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(blurRadius: 8, color: Colors.black12, offset: Offset(0, 2)),
        ],
      ),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 9,
        ),
        itemCount: 81,
        itemBuilder: (context, index) {
          final row = index ~/ 9;
          final col = index % 9;
          final value = board.grid[row][col];
          final fixed = board.fixed[row][col];
          final isSelected = row == selectedRow && col == selectedCol;
          final state = checkStates?[row][col] ?? 0;

          BorderSide thin = BorderSide(color: Colors.grey.shade400, width: 1);
          BorderSide thick = BorderSide(color: Colors.grey.shade700, width: 2);

          return InkWell(
            onTap: () => onCellTap(row, col),
            child: Container(
              decoration: BoxDecoration(
                color: state == 1
                    ? Colors.greenAccent.withOpacity(0.25)
                    : state == -1
                    ? Colors.redAccent.withOpacity(0.25)
                    : isSelected
                    ? theme.colorScheme.primary.withOpacity(0.12)
                    : theme.colorScheme.surface,
                border: Border(
                  top: (row % 3 == 0) ? thick : thin,
                  left: (col % 3 == 0) ? thick : thin,
                  right: (col == 8) ? thick : BorderSide.none,
                  bottom: (row == 8) ? thick : BorderSide.none,
                ),
              ),
              child: Center(
                child: Text(
                  value == 0 ? '' : value.toString(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: fixed ? FontWeight.w700 : FontWeight.w500,
                    color: fixed
                        ? theme.colorScheme.onSurface
                        : theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
