import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NoteCard extends StatelessWidget {
  final String id;
  final String title;
  final int progress;
  final bool isCompleted;
  final bool isFavorite;
  final List<String> tags;
  final String? coverImageSrc;
  final bool isHorizontal;
  final VoidCallback? onDelete;
  final VoidCallback? onToggleFavorite;

  /// Distinguishes the same note rendered in different lists (e.g. the
  /// favorites section and the full list on the home page).
  final String keySuffix;

  const NoteCard({
    super.key,
    required this.id,
    required this.title,
    required this.progress,
    this.isCompleted = false,
    this.isFavorite = false,
    this.tags = const [],
    this.coverImageSrc,
    this.isHorizontal = false,
    this.onDelete,
    this.onToggleFavorite,
    this.keySuffix = 'main',
  });

  Future<bool?> _confirmDelete(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF232323),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Color(0xFF2E2E2E)),
        ),
        title: const Text(
          'Delete note?',
          style: TextStyle(
            color: Color(0xFFF5F5F5),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Are you sure you want to delete "$title"? This action cannot be undone.',
          style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Color(0xFF9E9E9E)),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8754A),
              elevation: 0,
            ),
            child: const Text(
              'Delete',
              style: TextStyle(
                color: Color(0xFF0D0D0D),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cardContent = isHorizontal
        ? _buildHorizontalContent(context)
        : _buildVerticalContent(context);

    if (onDelete == null) {
      return cardContent;
    }

    return Dismissible(
      key: Key('note_${id}_$keySuffix'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (direction) async {
        final confirmed = await _confirmDelete(context);
        return confirmed ?? false;
      },
      onDismissed: (direction) {
        onDelete?.call();
      },
      background: Container(
        margin: const EdgeInsets.only(bottom: 8),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: const Color(0xFFE8754A).withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFE8754A)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'Delete',
              style: TextStyle(
                color: Color(0xFFE8754A),
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.delete_outline, color: Color(0xFFE8754A), size: 20),
          ],
        ),
      ),
      child: cardContent,
    );
  }

  Widget _buildVerticalContent(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF232323),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF2E2E2E)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push('/note/$id'),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                // Compact Icon
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? const Color(0xFFE8754A).withValues(alpha: 0.12)
                        : const Color(0xFF2E2E2E),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    isCompleted ? Icons.check_circle : Icons.menu_book,
                    size: 20,
                    color: isCompleted
                        ? const Color(0xFFE8754A)
                        : const Color(0xFF9E9E9E),
                  ),
                ),
                const SizedBox(width: 10),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFF5F5F5),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 6),
                      // Progress bar
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: LinearProgressIndicator(
                                value: progress / 100,
                                backgroundColor: const Color(0xFF2E2E2E),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  isCompleted
                                      ? const Color(0xFFE8754A)
                                      : const Color(0xFFE8754A),
                                ),
                                minHeight: 3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$progress%',
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF9E9E9E),
                            ),
                          ),
                        ],
                      ),
                      if (tags.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 4,
                          runSpacing: 2,
                          children: tags.take(3).map((tag) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 1,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF2E2E2E),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                '#$tag',
                                style: const TextStyle(
                                  fontSize: 9,
                                  color: Color(0xFF9E9E9E),
                                  fontFamily: 'JetBrainsMono',
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ],
                  ),
                ),
                // Star Button ONLY (Primary color when active, muted outline when inactive)
                if (onToggleFavorite != null)
                  IconButton(
                    icon: Icon(
                      isFavorite ? Icons.star : Icons.star_border,
                      size: 20,
                      color: isFavorite
                          ? const Color(0xFFE8754A)
                          : const Color(0xFF616161),
                    ),
                    onPressed: onToggleFavorite,
                    tooltip: isFavorite
                        ? 'Remove from favorites'
                        : 'Add to favorites',
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 32,
                    ),
                  )
                else if (isFavorite)
                  const Padding(
                    padding: EdgeInsets.only(left: 4),
                    child: Icon(Icons.star, size: 18, color: Color(0xFFE8754A)),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHorizontalContent(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF232323),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF2E2E2E)),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push('/note/$id'),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top row: icon + star
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? const Color(0xFFE8754A).withValues(alpha: 0.12)
                            : const Color(0xFF2E2E2E),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        isCompleted ? Icons.check_circle : Icons.menu_book,
                        size: 16,
                        color: isCompleted
                            ? const Color(0xFFE8754A)
                            : const Color(0xFF9E9E9E),
                      ),
                    ),
                    if (onToggleFavorite != null)
                      IconButton(
                        icon: Icon(
                          isFavorite ? Icons.star : Icons.star_border,
                          size: 18,
                          color: isFavorite
                              ? const Color(0xFFE8754A)
                              : const Color(0xFF616161),
                        ),
                        onPressed: onToggleFavorite,
                        tooltip: isFavorite
                            ? 'Remove from favorites'
                            : 'Add to favorites',
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      )
                    else if (isFavorite)
                      const Icon(
                        Icons.star,
                        size: 16,
                        color: Color(0xFFE8754A),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                // Title
                Flexible(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFF5F5F5),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 8),
                // Progress
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(2),
                        child: LinearProgressIndicator(
                          value: progress / 100,
                          backgroundColor: const Color(0xFF2E2E2E),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isCompleted
                                ? const Color(0xFFE8754A)
                                : const Color(0xFFE8754A),
                          ),
                          minHeight: 3,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '$progress%',
                      style: const TextStyle(
                        fontSize: 10,
                        color: Color(0xFF9E9E9E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
