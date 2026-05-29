import 'package:flutter/material.dart';

import 'shared.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({
    super.key,
    required this.language,
    required this.history,
    required this.onClear,
  });

  final AppLanguage language;
  final List<HistoryEntry> history;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final text = AppText(language);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (history.isNotEmpty)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: onClear,
                child: Text(text.clearHistory),
              ),
            ),
          if (history.isEmpty)
            SectionCard(
              child: Text(
                text.noHistory,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: const Color(0xFF496052),
                    ),
              ),
            )
          else
            ...history.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SectionCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${entry.product} - ${entry.createdAtLocal}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: const Color(0xFF163726),
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text('Kapci: ${entry.input['kapciRate20Kg'] ?? '-'}'),
                      Text('Oil: ${entry.input['oilRatePerKg'] ?? '-'}'),
                      Text('Cake: ${entry.input['cakeRatePerKg'] ?? '-'}'),
                      const SizedBox(height: 8),
                      Text(
                          'Total Cost: ${entry.summary['totalCost']?.toStringAsFixed(2) ?? '-'}'),
                      Text(
                        'Total Sales: ${entry.summary['totalSales']?.toStringAsFixed(2) ?? '-'}',
                      ),
                      Text(
                        'Difference: ${entry.summary['difference']?.toStringAsFixed(2) ?? '-'}',
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
