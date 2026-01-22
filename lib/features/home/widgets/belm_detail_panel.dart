import 'package:antam_manager/core/components/account_card.dart';
import 'package:antam_manager/core/theme/app_colors.dart';
import 'package:antam_manager/features/accounts/providers/account_providers.dart';
import 'package:antam_manager/features/home/providers/belm_providers.dart';
import 'package:antam_manager/features/home/data/models/time_belm_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:heroicons/heroicons.dart';
import 'package:intl/intl.dart';

import '../../../core/components/textfield/minimal_textfield.dart';

class BelmDetailPanel extends ConsumerWidget {
  final String belmId;
  final String belmName;
  final VoidCallback onClose;

  const BelmDetailPanel({
    super.key,
    required this.belmId,
    required this.belmName,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(accountProvidersProvider(belmId));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: const Border(left: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        belmName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            'Tambah Jam Buka',
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                          IconButton(
                            onPressed: () => _showAddTimeDialog(context, ref),
                            icon: HeroIcon(HeroIcons.plusCircle, size: 18),
                            tooltip: 'Tambah Waktu Buka',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(icon: const Icon(Icons.close), onPressed: onClose),
              ],
            ),
          ),
          const Divider(height: 1),

          // Body - Time Schedule Section
          Expanded(
            child: Column(
              children: [
                // Time Schedule List
                Expanded(
                  flex: 1,
                  child: _buildTimeScheduleSection(context, ref),
                ),
                const Divider(height: 1),
                // Accounts Section
                Expanded(
                  flex: 5,
                  child: accountsAsync.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (error, stack) =>
                        Center(child: Text('Error: $error')),
                    data: (accounts) {
                      if (accounts.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.folder_off_outlined,
                                size: 48,
                                color: AppColors.textHints,
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'No accounts found',
                                style: TextStyle(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 16),
                              FilledButton.icon(
                                onPressed: () =>
                                    _showAddAccountDialog(context, ref),
                                icon: const Icon(Icons.add),
                                label: const Text('Add Account'),
                              ),
                            ],
                          ),
                        );
                      }

                      return ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount:
                            accounts.length + 1, // +1 for Add Button at bottom
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          if (index == accounts.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 16.0),
                              child: OutlinedButton.icon(
                                onPressed: () =>
                                    _showAddAccountDialog(context, ref),

                                icon: HeroIcon(
                                  HeroIcons.userPlus,
                                  size: 20,
                                  style: HeroIconStyle.solid,
                                ),
                                label: const Text(
                                  'Tambah Akun Baru',
                                  style: TextStyle(fontSize: 14),
                                ),
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 20,
                                  ),
                                  side: const BorderSide(
                                    color: AppColors.primary,
                                  ),
                                  foregroundColor: AppColors.primary,
                                ),
                              ),
                            );
                          }
                          final account = accounts[index];
                          return AccountCard(
                            account: account,
                            onEdit: () => _showEditAccountDialog(
                              context,
                              ref,
                              account.id,
                              account.name,
                              account.email,
                              account.password,
                              account.noHp,
                            ),
                            onDelete: () => _showDeleteConfirmation(
                              context,
                              ref,
                              account.id,
                              account.name,
                            ),
                            onAddSuccess: (date) async {
                              await ref
                                  .read(
                                    accountProvidersProvider(belmId).notifier,
                                  )
                                  .addSuccess(account.id, date);
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddAccountDialog(BuildContext context, WidgetRef ref) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final noHpController = TextEditingController();
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text(
          'Tambah Akun Baru',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MinimalTextField(controller: nameController, label: 'Nama'),
            const SizedBox(height: 10),
            MinimalTextField(controller: emailController, label: 'Email'),
            const SizedBox(height: 10),
            MinimalTextField(
              controller: noHpController,
              label: 'No.Hp(Optional)',
            ),
            const SizedBox(height: 10),
            MinimalTextField(
              controller: passwordController,
              label: 'Password',
              obscureText: false,
            ),
            const SizedBox(height: 10),
          ],
        ),
        actionsPadding: const EdgeInsets.only(bottom: 22, right: 22),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
              textStyle: const TextStyle(fontWeight: FontWeight.w500),
              minimumSize: const Size(64, 36),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameController.text.isNotEmpty &&
                  emailController.text.isNotEmpty &&
                  passwordController.text.isNotEmpty) {
                await ref
                    .read(accountProvidersProvider(belmId).notifier)
                    .addAccount(
                      belmId,
                      nameController.text.trim(),
                      emailController.text.trim(),
                      noHpController.text.trim().isEmpty
                          ? null
                          : int.parse(noHpController.text.trim()!),
                      passwordController.text.trim(),
                    );
                if (context.mounted) Navigator.pop(context);
              }
            },
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              minimumSize: const Size(64, 36),
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontWeight: FontWeight.w500),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  void _showEditAccountDialog(
    BuildContext context,
    WidgetRef ref,
    String id,
    String currentName,
    String currentEmail,
    String currentPassword,
    int? currentNoHp,
  ) {
    final nameController = TextEditingController(text: currentName);
    final emailController = TextEditingController(text: currentEmail);
    final passwordController = TextEditingController(text: currentPassword);
    final noHpController = TextEditingController(text: currentNoHp?.toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text(
          'Edit Akun',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MinimalTextField(controller: nameController, label: 'Nama'),
            const SizedBox(height: 10),
            MinimalTextField(controller: emailController, label: 'Email'),
            const SizedBox(height: 10),
            MinimalTextField(
              controller: noHpController,
              label: 'No.Hp(Optional)',
            ),
            const SizedBox(height: 10),
            MinimalTextField(
              controller: passwordController,
              label: 'Password',
              obscureText: false,
            ),
            const SizedBox(height: 10),
          ],
        ),
        actionsPadding: const EdgeInsets.only(bottom: 22, right: 22),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
              textStyle: const TextStyle(fontWeight: FontWeight.w500),
              minimumSize: const Size(64, 36),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              print('no hp: ${noHpController.text.trim()}');
              if (nameController.text.isNotEmpty &&
                  emailController.text.isNotEmpty &&
                  passwordController.text.isNotEmpty) {
                await ref
                    .read(accountProvidersProvider(belmId).notifier)
                    .updateAccount(
                      id,
                      nameController.text.trim(),
                      emailController.text.trim(),
                      noHpController.text.trim().isEmpty
                          ? null
                          : int.parse(noHpController.text.trim()),
                      passwordController.text.trim(),
                    );
                if (context.mounted) Navigator.pop(context);
              }
            },
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              minimumSize: const Size(64, 36),
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontWeight: FontWeight.w500),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 0,
            ),
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  // Minimalis dan modern TextField
  // Shadow: none, border: low, fill: gentle, focus ring: primary color

  void _showDeleteConfirmation(
    BuildContext context,
    WidgetRef ref,
    String id,
    String name,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: Text('Are you sure you want to delete "$name"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () async {
              await ref
                  .read(accountProvidersProvider(belmId).notifier)
                  .deleteAccount(id);
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeScheduleSection(BuildContext context, WidgetRef ref) {
    final belmAsync = ref.watch(belmByIdProvider(belmId));

    return belmAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
      data: (belm) {
        if (belm == null) {
          return const Center(child: Text('Belm not found'));
        }

        final timeList = belm.timeBelmModel;

        if (timeList.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                HeroIcon(
                  HeroIcons.clock,
                  size: 48,
                  color: AppColors.textHints,
                ),
                const SizedBox(height: 16),
                Text(
                  'Belum ada jadwal waktu buka',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                // const SizedBox(height: 16),
                // FilledButton.icon(
                //   onPressed: () => _showAddTimeDialog(context, ref),
                //   icon: const Icon(Icons.add),
                //   label: const Text('Tambah Waktu Buka'),
                // ),
              ],
            ),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: timeList.map((time) {
              return _buildTimeChip(context, ref, time);
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildTimeChip(
    BuildContext context,
    WidgetRef ref,
    TimeBelmModel time,
  ) {
    final timeFormat = DateFormat('HH:mm');
    final timeStr = timeFormat.format(time.time);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.1),
            AppColors.primaryLight.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              Icons.access_time_rounded,
              size: 14,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            timeStr,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: () => _showDeleteTimeConfirmation(context, ref, time.id),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(Icons.close, size: 14, color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddTimeDialog(BuildContext context, WidgetRef ref) {
    DateTime selectedDate = DateTime.now();
    TimeOfDay selectedTime = TimeOfDay.now();

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text(
            'Tambah Waktu Buka',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              OutlinedButton.icon(
                onPressed: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: selectedTime,
                  );
                  if (picked != null) {
                    setState(() {
                      selectedTime = picked;
                    });
                  }
                },
                icon: const Icon(Icons.access_time),
                label: Text(selectedTime.format(context)),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
          actionsPadding: const EdgeInsets.only(bottom: 22, right: 22),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.textSecondary,
                textStyle: const TextStyle(fontWeight: FontWeight.w500),
                minimumSize: const Size(64, 36),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () async {
                final combinedDateTime = DateTime(
                  selectedDate.year,
                  selectedDate.month,
                  selectedDate.day,
                  selectedTime.hour,
                  selectedTime.minute,
                );

                try {
                  final notifier = ref.read(belmListProvider.notifier);
                  await notifier.addTimeBelm(belmId, combinedDateTime);
                  if (dialogContext.mounted) Navigator.pop(dialogContext);
                } catch (e) {
                  if (dialogContext.mounted) {
                    ScaffoldMessenger.of(
                      dialogContext,
                    ).showSnackBar(SnackBar(content: Text('Error: $e')));
                  }
                }
              },
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                minimumSize: const Size(64, 36),
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                textStyle: const TextStyle(fontWeight: FontWeight.w500),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text('Tambah'),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteTimeConfirmation(
    BuildContext context,
    WidgetRef ref,
    String timeId,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Hapus Waktu Buka'),
        content: const Text('Yakin ingin menghapus waktu buka ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () async {
              try {
                final notifier = ref.read(belmListProvider.notifier);
                await notifier.deleteTimeBelm(belmId, timeId);
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              } catch (e) {
                if (dialogContext.mounted) {
                  ScaffoldMessenger.of(
                    dialogContext,
                  ).showSnackBar(SnackBar(content: Text('Error: $e')));
                }
              }
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
