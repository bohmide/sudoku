import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Menu principal avec actions: Nouvelle Partie, Règles, Quitter.
class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  Future<String?> _chooseDifficulty(BuildContext context) async {
    return showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Choisir la difficulté'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: const Text('Facile'),
                onTap: () => Navigator.pop(context, 'easy'),
              ),
              ListTile(
                title: const Text('Moyen'),
                onTap: () => Navigator.pop(context, 'medium'),
              ),
              ListTile(
                title: const Text('Difficile'),
                onTap: () => Navigator.pop(context, 'hard'),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showRules(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => const AlertDialog(
        title: Text('Règles du Sudoku'),
        content: Text(
          'Remplissez la grille 9x9 avec des chiffres de 1 à 9.\n+Chaque ligne, chaque colonne et chaque bloc 3x3 doit contenir tous les chiffres sans répétition.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sudoku')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FilledButton.tonal(
                onPressed: () async {
                  final difficulty = await _chooseDifficulty(context);
                  if (difficulty != null) {
                    // Navigue vers l'écran de jeu avec la difficulté choisie
                    // comme argument.
                    // L'écran de jeu générera une nouvelle grille.
                    // ignore: use_build_context_synchronously
                    Navigator.pushNamed(
                      context,
                      '/game',
                      arguments: difficulty,
                    );
                  }
                },
                child: const Text('Nouvelle Partie'),
              ),
              const SizedBox(height: 12),
              FilledButton.tonal(
                onPressed: () => _showRules(context),
                child: const Text('Règles'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => SystemNavigator.pop(),
                child: const Text('Quitter'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
