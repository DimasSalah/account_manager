import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'icon': Icons.play_arrow_rounded,
        'label': 'Video',
        'size': '77.8 gb',
        'color': AppColors.surface,
        'iconColor': AppColors.textSecondary,
      },
      {
        'icon': Icons.music_note_rounded,
        'label': 'Audio',
        'size': '98.8 gb',
        'color': AppColors.surface,
        'iconColor': AppColors.textSecondary,
      },
      {
        'icon': Icons.description_outlined,
        'label': 'Documents',
        'size': '100.2 mb',
        'color': AppColors.surface,
        'iconColor': AppColors.textSecondary,
      },
      {
        'icon': Icons.inventory_2_outlined,
        'label': 'Archive',
        'size': '1,180 mb',
        'color': AppColors.surface,
        'iconColor': AppColors.textSecondary,
      },
      {
        'icon': Icons.mic_none_outlined,
        'label': 'Recordings',
        'size': '778 mb',
        'color': AppColors.surface,
        'iconColor': AppColors.textSecondary,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row(
        //   children: [
        //     Text(
        //       'Browse By Category',
        //       style: Theme.of(
        //         context,
        //       ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        //     ),
        //     const SizedBox(width: 8),
        //     Icon(Icons.info_outline, size: 18, color: AppColors.textHints),
        //   ],
        // ),
        // const SizedBox(height: 16),
        // SizedBox(
        //   height: 120, // Check height constraint
        //   child: ListView.separated(
        //     scrollDirection: Axis.horizontal,
        //     itemCount: categories.length,
        //     separatorBuilder: (context, index) => const SizedBox(width: 16),
        //     itemBuilder: (context, index) {
        //       final cat = categories[index];
        //       return _CategoryCard(
        //         icon: cat['icon'] as IconData,
        //         label: cat['label'] as String,
        //         sizeText: cat['size'] as String,
        //         backgroundColor: cat['color'] as Color,
        //         iconColor: cat['iconColor'] as Color,
        //         isSelected: index == 0,
        //       );
        //     },
        //   ),
        // ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sizeText;
  final Color backgroundColor;
  final Color iconColor;
  final bool isSelected;

  const _CategoryCard({
    required this.icon,
    required this.label,
    required this.sizeText,
    required this.backgroundColor,
    required this.iconColor,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? const Color(0xFF3949AB) : AppColors.cardBorder,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: iconColor, size: 28),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: isSelected
                      ? const Color(0xFF3949AB)
                      : AppColors.textPrimary,
                ),
              ),
              Text(
                '$sizeText Total',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
