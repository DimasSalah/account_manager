import 'package:antam_manager/core/components/account_card.dart';
import 'package:antam_manager/core/theme/app_colors.dart';
import 'package:antam_manager/features/accounts/providers/account_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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
                      Text(
                        'Account Details',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(icon: const Icon(Icons.close), onPressed: onClose),
              ],
            ),
          ),
          const Divider(height: 1),

          // Body
          Expanded(
            child: accountsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(child: Text('Error: $error')),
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
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: () => _showAddAccountDialog(context, ref),
                          icon: const Icon(Icons.add),
                          label: const Text('Add Account'),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: accounts.length + 1, // +1 for Add Button at bottom
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    if (index == accounts.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 16.0),
                        child: OutlinedButton.icon(
                          onPressed: () => _showAddAccountDialog(context, ref),
                          icon: const Icon(Icons.add),
                          label: const Text('Tambah Akun Baru'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.all(16),
                            side: const BorderSide(color: AppColors.primary),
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
                      ),
                      onDelete: () => _showDeleteConfirmation(
                        context,
                        ref,
                        account.id,
                        account.name,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showAddAccountDialog(BuildContext context, WidgetRef ref) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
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
            MinimalTextField(
              controller: emailController,
              label: 'Email/No.Hp',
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

  void _showEditAccountDialog(
    BuildContext context,
    WidgetRef ref,
    String id,
    String currentName,
    String currentEmail,
    String currentPassword,
  ) {
    final nameController = TextEditingController(text: currentName);
    final emailController = TextEditingController(text: currentEmail);
    final passwordController = TextEditingController(text: currentPassword);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text(
          'Edit Account',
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
            MinimalTextField(
              controller: emailController,
              label: 'Email/No.Hp',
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
                    .updateAccount(
                      id,
                      nameController.text.trim(),
                      emailController.text.trim(),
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
}

