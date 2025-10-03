import 'package:flutter/material.dart';
import '../models/sudoku_board.dart';
import '../services/sudoku_generator.dart';
import '../services/sudoku_solver.dart';
import '../widgets/number_input.dart';
import '../widgets/sudoku_grid.dart';

/// Écran principal du jeu Sudoku.
class SudokuScreen extends StatefulWidget {
  const SudokuScreen({super.key});

  @override
  State<SudokuScreen> createState() => _SudokuScreenState();
}

class _SudokuScreenState extends State<SudokuScreen> {
  SudokuBoard? _board;
  int? _selectedRow;
  int? _selectedCol;
  String _difficulty = 'easy';
  // -1 = incorrect, 0 = neutre/non vérifié, 1 = correct
  List<List<int>>? _checkStates;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is String) {
      _difficulty = arg;
    }
    _startNewGame();
  }

  void _startNewGame() {
    final generator = SudokuGenerator();
    final board = generator.generate(difficulty: _difficulty);
    setState(() {
      _board = board;
      _selectedRow = null;
      _selectedCol = null;
      _checkStates = null;
    });
  }

  void _onCellTap(int row, int col) {
    if (_board == null) return;
    if (_board!.fixed[row][col]) return; // Ne pas sélectionner les cases fixes
    setState(() {
      _selectedRow = row;
      _selectedCol = col;
    });
  }

  void _onInput(int? value) {
    if (_board == null) return;
    if (_selectedRow == null || _selectedCol == null) return;
    if (value == null) {
      setState(() {
        _board!.clearCell(_selectedRow!, _selectedCol!);
        _checkStates = null; // efface les couleurs après modification
      });
      return;
    }
    if (_board!.isValidPlacement(_selectedRow!, _selectedCol!, value)) {
      setState(() {
        _board!.setCell(_selectedRow!, _selectedCol!, value);
        _checkStates = null; // efface les couleurs après modification
      });
    }
  }

  void _verify() {
    if (_board == null) return;
    final solver = SudokuSolver();
    final solved = solver.solvedCopy(_board!);
    if (solved == null) {
      // si jamais non résolvable, ne rien faire (pas d'alerte, pas de reset)
      return;
    }
    final states = List.generate(9, (_) => List<int>.filled(9, 0));
    for (int r = 0; r < 9; r++) {
      for (int c = 0; c < 9; c++) {
        if (_board!.fixed[r][c]) {
          states[r][c] = 0; // ne colore pas les cases fixes
          continue;
        }
        final v = _board!.grid[r][c];
        if (v == 0) {
          states[r][c] = 0; // vide -> neutre
        } else if (v == solved.grid[r][c]) {
          states[r][c] = 1; // correct
        } else {
          states[r][c] = -1; // incorrect
        }
      }
    }
    setState(() {
      _checkStates = states;
    });
  }

  @override
  Widget build(BuildContext context) {
    final board = _board;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sudoku'),
        actions: [
          IconButton(
            tooltip: 'Nouvelle Partie',
            onPressed: _startNewGame,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: board == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: SudokuGrid(
                          board: board,
                          selectedRow: _selectedRow,
                          selectedCol: _selectedCol,
                          onCellTap: _onCellTap,
                          checkStates: _checkStates,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  NumberInput(
                    onNumber: (n) => _onInput(n),
                    onClear: () => _onInput(null),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.tonal(
                          onPressed: () => _onInput(null),
                          child: const Text('Effacer'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton.tonal(
                          onPressed: _verify,
                          child: const Text('Vérifier'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _startNewGame,
                          child: const Text('Nouvelle Partie'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
