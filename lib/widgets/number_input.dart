import 'package:flutter/material.dart';

/// Pavé numérique pour saisir 1..9 et un bouton Effacer.
class NumberInput extends StatelessWidget {
  const NumberInput({super.key, required this.onNumber, required this.onClear});

  final void Function(int number) onNumber;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            runSpacing: 8,
            children: [
              for (int n = 1; n <= 9; n++)
                SizedBox(
                  width: 40,
                  child: FilledButton.tonal(
                    onPressed: () => onNumber(n),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.all(8),
                    ),
                    child: Text('$n'),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        FilledButton(
          onPressed: onClear,
          style: FilledButton.styleFrom(
            backgroundColor: theme.colorScheme.errorContainer,
            foregroundColor: theme.colorScheme.onErrorContainer,
          ),
          child: const Icon(Icons.backspace_outlined),
        ),
      ],
    );
  }
}
