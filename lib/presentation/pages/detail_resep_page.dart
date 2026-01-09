import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../design_system/spacing.dart';
import '../../controllers/recipe_controller.dart';
import '../../models/recipe.dart';
import '../widgets/custom_button.dart';

class DetailResepPage extends StatefulWidget {
  final Recipe recipe;

  const DetailResepPage({super.key, required this.recipe});

  @override
  State<DetailResepPage> createState() => _DetailResepPageState();
}

class _DetailResepPageState extends State<DetailResepPage> {
  late Recipe _recipe;
  bool _isEditing = false;
  final TextEditingController _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _recipe = widget.recipe;
    _noteController.text = _recipe.note ?? '';
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.text),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Detail Resep', style: AppTypography.title),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _isEditing = !_isEditing;
              });
            },
            child: Text(
              _isEditing ? 'Batal' : 'Edit',
              style: AppTypography.body.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Recipe Title and Category
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radius),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _recipe.title,
                    style: AppTypography.title.copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withAlpha(25),
                      borderRadius: BorderRadius.circular(AppSpacing.sm),
                    ),
                    child: Text(
                      'Kategori: ${_recipe.category}',
                      style: AppTypography.caption.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Bahan-bahan Section
            _buildSection(title: 'Bahan-bahan', content: _recipe.ingredients),
            const SizedBox(height: AppSpacing.md),

            // Langkah-langkah Section
            _buildSection(title: 'Langkah-langkah', content: _recipe.steps),
            const SizedBox(height: AppSpacing.md),

            // Catatan Section
            _buildNoteSection(),

            const SizedBox(height: AppSpacing.lg),

            // Simpan ke Favorit Button
            CustomButton(
              label: 'Simpan ke Favorit',
              icon: Icons.favorite_border,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Resep disimpan ke favorit'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
            ),

            if (_isEditing) ...[
              const SizedBox(height: AppSpacing.md),
              CustomButton(label: 'Simpan', onPressed: _saveNote),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    final lines = content
        .split('\n')
        .where((line) => line.trim().isNotEmpty)
        .toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.section),
          const SizedBox(height: AppSpacing.sm),
          ...lines.map(
            (line) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• ', style: AppTypography.body),
                  Expanded(child: Text(line.trim(), style: AppTypography.body)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Catatan', style: AppTypography.section),
          const SizedBox(height: AppSpacing.sm),
          if (_isEditing)
            TextField(
              controller: _noteController,
              maxLines: 3,
              style: AppTypography.body,
              decoration: InputDecoration(
                hintText: 'Catatan tambahan (opsional)',
                hintStyle: AppTypography.body.copyWith(color: AppColors.muted),
                filled: true,
                fillColor: AppColors.background,
                contentPadding: const EdgeInsets.all(AppSpacing.md),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radius),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radius),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radius),
                  borderSide: const BorderSide(
                    color: AppColors.primary,
                    width: 2,
                  ),
                ),
              ),
            )
          else
            Text(
              _recipe.note?.isNotEmpty == true
                  ? _recipe.note!
                  : 'Tidak ada catatan',
              style: AppTypography.body.copyWith(
                color: _recipe.note?.isNotEmpty == true
                    ? AppColors.text
                    : AppColors.muted,
                fontStyle: _recipe.note?.isNotEmpty == true
                    ? FontStyle.normal
                    : FontStyle.italic,
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _saveNote() async {
    if (_recipe.id == null) return;

    final controller = context.read<RecipeController>();
    final success = await controller.updateRecipeNote(
      _recipe.id!,
      _noteController.text,
    );

    if (success && mounted) {
      setState(() {
        _recipe = Recipe(
          id: _recipe.id,
          title: _recipe.title,
          category: _recipe.category,
          ingredients: _recipe.ingredients,
          steps: _recipe.steps,
          note: _noteController.text,
          createdAt: _recipe.createdAt,
          updatedAt: DateTime.now(),
        );
        _isEditing = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Catatan berhasil disimpan'),
          backgroundColor: AppColors.primary,
        ),
      );
    }
  }
}
