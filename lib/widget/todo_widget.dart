import 'package:flutter/material.dart';
import 'package:jsonplaceholder/model/todos.dart';

class TodoWidget extends StatelessWidget {
  final Todos todos;
  final ValueChanged<bool?>? onChanged;
  final VoidCallback? onTap;

  const TodoWidget({
    super.key,
    required this.todos,
    this.onChanged,
    this.onTap,
  });

  // Kapitalisasi huruf pertama judul
  String _capitalizeTitle(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isCompleted = todos.completed;
    final toggleStatus =
        onTap ?? (onChanged == null ? null : () => onChanged!(!isCompleted));

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        border: Border.all(color: scheme.onSurface, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: scheme.onSurface.withValues(alpha: 0.18),
            blurRadius: 0,
            offset: const Offset(3, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: toggleStatus,
          splashColor: scheme.tertiary.withValues(alpha: 0.3),
          highlightColor: scheme.tertiary.withValues(alpha: 0.15),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: isCompleted,
                  activeColor: scheme.primary,
                  onChanged: onChanged,
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            isCompleted
                                ? Icons.task_alt_rounded
                                : Icons.radio_button_unchecked_rounded,
                            size: 14,
                            color: isCompleted
                                ? scheme.secondary
                                : scheme.primary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'TASK / ${todos.id.toString().padLeft(3, '0')}',
                            style: textTheme.labelSmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      Text(
                        _capitalizeTitle(todos.title),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: isCompleted
                              ? scheme.onSurfaceVariant.withValues(alpha: 0.6)
                              : scheme.onSurface,
                          decoration: isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          height: 1.3,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 7,
                        runSpacing: 6,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: scheme.surface,
                              border: Border.all(color: scheme.outline),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.person_outline_rounded,
                                  size: 12,
                                  color: scheme.onSurfaceVariant,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'USER ${todos.userId}',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: scheme.onSurfaceVariant,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isCompleted
                                  ? scheme.tertiaryContainer
                                  : scheme.errorContainer,
                              border: Border.all(
                                color: isCompleted
                                    ? scheme.tertiary
                                    : scheme.error,
                              ),
                            ),
                            child: Text(
                              isCompleted ? 'SELESAI' : 'TERTUNDA',
                              style: textTheme.labelSmall?.copyWith(
                                color: isCompleted
                                    ? scheme.onTertiaryContainer
                                    : scheme.onErrorContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
