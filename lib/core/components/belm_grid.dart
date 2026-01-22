import 'package:antam_manager/core/components/responsive_layout.dart';
import 'package:antam_manager/features/home/data/models/belm_model.dart';
import 'package:flutter/material.dart';
import 'belm_card.dart';
import '../theme/app_colors.dart';

class BelmGrid extends StatelessWidget {
  final List<BelmModel> belms;
  final Function(BelmModel) onBelmTap;
  final VoidCallback onAddBelm;
  final Function(BelmModel)? onEdit;
  final Function(BelmModel)? onDelete;

  const BelmGrid({
    super.key,
    required this.belms,
    required this.onBelmTap,
    required this.onAddBelm,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (belms.isEmpty) {
      return _AddBelmCard(onTap: onAddBelm);
    }

    int crossAxisCount = 2;
    if (ResponsiveLayout.isTablet(context)) {
      crossAxisCount = 3;
    } else if (ResponsiveLayout.isDesktop(context)) {
      crossAxisCount = 4;
    }
    final totalItems = belms.length + 1;

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 3.7,
      ),
      itemCount: totalItems,
      itemBuilder: (context, index) {
        if (index == belms.length) {
          return _AddBelmCard(onTap: onAddBelm);
        }

        final belm = belms[index];
        return BelmCard(
          belm: belm,
          onTap: () => onBelmTap(belm),
          onEdit: onEdit != null ? () => onEdit!(belm) : null,
          onDelete: onDelete != null ? () => onDelete!(belm) : null,
        );
      },
    );
  }
}

class _AddBelmCard extends StatelessWidget {
  final VoidCallback onTap;
  const _AddBelmCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.3),
            style: BorderStyle.solid,
          ),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.add_circle_outline, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                'Tambah Folder',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
