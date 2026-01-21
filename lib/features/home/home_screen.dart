import 'package:antam_manager/core/components/belm_grid.dart';
import 'package:antam_manager/core/components/category_section.dart';
import 'package:antam_manager/core/components/custom_header.dart';
import 'package:antam_manager/core/components/textfield/minimal_textfield.dart';
import 'package:antam_manager/core/theme/app_colors.dart';
import 'package:antam_manager/features/home/providers/belm_providers.dart';
import 'package:antam_manager/features/home/widgets/belm_detail_panel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final selectedBelmIdProvider = StateProvider<String?>((ref) => null);
final selectedBelmNameProvider = StateProvider<String?>((ref) => null);

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final belmListAsync = ref.watch(belmListProvider);
    final selectedBelmId = ref.watch(selectedBelmIdProvider);
    final selectedBelmName = ref.watch(selectedBelmNameProvider);

    return Scaffold(
      body: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Main Content
            Expanded(
              flex: 7,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const CustomHeader(),
                    const SizedBox(height: 32),
                    const CategorySection(),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Semua Belm',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        // Actions
                        Row(
                          children: [
                            TextButton.icon(
                              onPressed: () {},
                              icon: const Icon(
                                Icons.calendar_today_outlined,
                                size: 16,
                              ),
                              label: const Text('Newest First'),
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    belmListAsync.when(
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (error, stack) =>
                          Center(child: Text('Error: $error')),
                      data: (belmList) {
                        return BelmGrid(
                          belms: belmList,
                          onBelmTap: (belm) {
                            ref.read(selectedBelmIdProvider.notifier).state =
                                belm.id;
                            ref.read(selectedBelmNameProvider.notifier).state =
                                belm.name;
                          },
                          onAddBelm: () => _showAddDialog(context, ref),
                          onEdit: (belm) =>
                              _showEditDialog(context, ref, belm.id, belm.name),
                          onDelete: (belm) {
                            // If deleted belm matches selection, clear selection
                            if (belm.id == selectedBelmId) {
                              ref.read(selectedBelmIdProvider.notifier).state =
                                  null;
                              ref
                                      .read(selectedBelmNameProvider.notifier)
                                      .state =
                                  null;
                            }
                            _showDeleteConfirmation(
                              context,
                              ref,
                              belm.id,
                              belm.name,
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),

            // Side Panel for Details
            if (selectedBelmId != null && selectedBelmName != null) ...[
              const VerticalDivider(width: 1, color: AppColors.divider),
              Expanded(
                flex: 3, // 30% width for panel
                child: BelmDetailPanel(
                  belmId: selectedBelmId,
                  belmName: selectedBelmName,
                  onClose: () {
                    ref.read(selectedBelmIdProvider.notifier).state = null;
                    ref.read(selectedBelmNameProvider.notifier).state = null;
                  },
                ),
              ),
            ],
          ],
        ),
      ),
      // No FAB
    );
  }

  void _showAddDialog(BuildContext context, WidgetRef ref) {
    final nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Tambah Folder Baru'),
        content: MinimalTextField(controller: nameController, label: 'Nama'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameController.text.trim().isEmpty) return;

              try {
                final notifier = ref.read(belmListProvider.notifier);
                await notifier.addBelm(nameController.text.trim());
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              } catch (e) {
                // Error handling if needed
              }
            },
            child: const Text('Tambah'),
          ),
        ],
      ),
    );
  }

  void _showEditDialog(
    BuildContext context,
    WidgetRef ref,
    String id,
    String currentName,
  ) {
    final nameController = TextEditingController(text: currentName);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Edit Belm'),
        content: MinimalTextField(
          controller: nameController,
          label: "Nama",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () async {
              if (nameController.text.trim().isEmpty) return;
              try {
                final notifier = ref.read(belmListProvider.notifier);
                await notifier.updateBelm(id, nameController.text.trim());
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              } catch (e) {
                // Error handling
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(
    BuildContext context,
    WidgetRef ref,
    String id,
    String name,
  ) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Hapus Belm'),
        content: Text('Yakin ingin menghapus "$name"?'),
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
                await notifier.deleteBelm(id);
                if (dialogContext.mounted) Navigator.pop(dialogContext);
              } catch (e) {
                // Error handling
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
