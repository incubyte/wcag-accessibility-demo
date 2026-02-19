import 'package:flutter/material.dart';
import 'package:wcag_accessibility_demo/data/models.dart';

class PrincipleCard extends StatelessWidget {
  final Principle principle;
  final bool enabled;
  final VoidCallback? onTap;

  const PrincipleCard({
    super.key,
    required this.principle,
    required this.enabled,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: enabled ? 2 : 0,
      color: enabled ? null : theme.colorScheme.surfaceContainerHighest,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: enabled
                        ? theme.colorScheme.primary
                        : theme.colorScheme.outline,
                    child: Text(
                      '${principle.number}',
                      style: TextStyle(
                        color: enabled
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      principle.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: enabled
                            ? null
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  if (!enabled)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: theme.colorScheme.outline,
                        ),
                      ),
                      child: Text(
                        'Coming Soon',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                principle.description,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color:
                      enabled ? null : theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
