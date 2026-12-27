import 'package:material_ui/material_ui.dart';

import '../theme.dart';

class ResultsHeader extends StatelessWidget {
  const ResultsHeader(this.label, this.count, {super.key});
  final String label;
  final int count;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 24, 20, 14),
    child: Row(
      children: [
        Flexible(child: Text(label, style: heading)),
        const SizedBox(width: 10),
        DecoratedBox(
          decoration: BoxDecoration(
            color: mint,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
            child: Text(
              '$count',
              style: const TextStyle(color: pine, fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    ),
  );
}

class ResultMessage extends StatelessWidget {
  const ResultMessage(this.message, {super.key, this.retry});
  final String message;
  final VoidCallback? retry;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            retry == null ? Icons.search_off_rounded : Icons.cloud_off_rounded,
            color: muted,
            size: 36,
          ),
          const SizedBox(height: 12),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: muted, fontSize: 16),
          ),
          if (retry != null)
            TextButton(onPressed: retry, child: const Text('Try again')),
        ],
      ),
    ),
  );
}
