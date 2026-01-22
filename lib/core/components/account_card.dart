import 'package:antam_manager/features/accounts/data/models/account_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:heroicons/heroicons.dart';
import '../theme/app_colors.dart';

class AccountCard extends StatelessWidget {
  final AccountModel account;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final Function(DateTime)? onAddSuccess;

  const AccountCard({
    super.key,
    required this.account,
    this.onEdit,
    this.onDelete,
    this.onAddSuccess,
  });

  @override
  Widget build(BuildContext context) {
    final daysLeft = _getDaysLeft();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.cardBorder,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header Row
          Row(
            children: [
              HeroIcon(
                HeroIcons.userCircle,
                size: 16,
                color: AppColors.primary,
                style: HeroIconStyle.solid,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  account.name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (daysLeft != null)
                Container(
                  margin: const EdgeInsets.only(left: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    '${daysLeft}d',
                    style: TextStyle(
                      color: AppColors.error,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              const SizedBox(width: 4),
              PopupMenuButton<String>(
                padding: EdgeInsets.zero,
                elevation: 0,
                surfaceTintColor: Colors.transparent,
                color: Colors.white,
                icon: HeroIcon(
                  HeroIcons.ellipsisVertical,
                  size: 16,
                  color: AppColors.textHints,
                ),
                onSelected: (value) async {
                  if (value == 'edit') onEdit?.call();
                  if (value == 'delete') onDelete?.call();
                  if (value == 'success') {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(2010),
                      lastDate: DateTime(2100),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            datePickerTheme: DatePickerThemeData(backgroundColor: AppColors.surface, surfaceTintColor: AppColors.surface, elevation: 0),
                            dialogTheme: DialogThemeData(backgroundColor: AppColors.surface, surfaceTintColor: AppColors.surface, elevation: 0),
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (date != null) {
                      onAddSuccess?.call(date);
                    }
                  }
                },
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: 'success',
                    child: Row(
                      children: [
                        HeroIcon(
                          HeroIcons.checkCircle,
                          size: 16,
                          color: AppColors.success,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Tandai Sukses',
                          style: TextStyle(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        HeroIcon(HeroIcons.pencil, size: 16),
                        const SizedBox(width: 8),
                        const Text('Edit Akun', style: TextStyle(fontSize: 13)),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        HeroIcon(
                          HeroIcons.trash,
                          size: 16,
                          color: AppColors.error,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Hapus ',
                          style: TextStyle(
                            color: AppColors.error,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          // Compact Info Rows
          _buildCompactInfoRow(
            context,
            HeroIcons.envelope,
            account.email,
          ),
          if (account.noHp != null)
            _buildCompactInfoRow(
              context,
              HeroIcons.phone,
              account.noHp.toString(),
            ),
          _buildCompactInfoRow(
            context,
            HeroIcons.lockClosed,
            account.password,
            isPassword: true,
          ),
        ],
      ),
    );
  }

  Widget _buildCompactInfoRow(
    BuildContext context,
    HeroIcons icon,
    String value, {
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.iconSecondary.withValues(alpha: 0.2)),
          color: AppColors.iconSecondary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            HeroIcon(
              icon,
              size: 12,
              color: AppColors.textSecondary,
              style: HeroIconStyle.outline,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textPrimary.withValues(alpha: 0.85),
                  fontWeight: isPassword ? FontWeight.w500 : FontWeight.normal,
                  fontFamily: isPassword ? 'Monospace' : null,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            InkWell(
              onTap: () {
                Clipboard.setData(ClipboardData(text: value));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Copied to clipboard'),
                    duration: const Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    margin: const EdgeInsets.all(16),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.all(2.0),
                child: Container(
                  padding: EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: 0.8),
                    border: Border.all(color: AppColors.surface),
                  ),
                  child: HeroIcon(
                    HeroIcons.clipboardDocument,
                    size: 12,
                    color: AppColors.surface,
                    style: HeroIconStyle.solid,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  int? _getDaysLeft() {
    if (account.success.isEmpty) return null;

    DateTime? latestDate;
    for (var s in account.success) {
      try {
        final date = DateTime.parse(s.date);
        if (latestDate == null || date.isAfter(latestDate)) {
          latestDate = date;
        }
      } catch (e) {
        // ignore
      }
    }

    if (latestDate == null) return null;

    final diff = DateTime.now().difference(latestDate).inDays;
    if (diff < 14) {
      return 14 - diff;
    }
    return null;
  }
}
