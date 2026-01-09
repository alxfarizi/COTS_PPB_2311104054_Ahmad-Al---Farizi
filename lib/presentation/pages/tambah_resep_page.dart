import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../design_system/spacing.dart';
import '../../controllers/recipe_controller.dart';
import '../../models/recipe.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';

class TambahResepPage extends StatefulWidget {
  const TambahResepPage({super.key});

  @override
  State<TambahResepPage> createState() => _TambahResepPageState();
}

class _TambahResepPageState extends State<TambahResepPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _stepsController = TextEditingController();
  final _noteController = TextEditingController();

  String _selectedCategory = 'Sarapan';
  bool _isLoading = false;

  final List<String> _categories = [
    'Sarapan',
    'Makan Siang',
    'Makan Malam',
    'Dessert',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _ingredientsController.dispose();
    _stepsController.dispose();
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
        title: Text('Tambah Resep', style: AppTypography.title),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Judul Resep
              CustomTextField(
                label: 'Judul Resep',
                hint: 'Judul resep wajib diisi',
                controller: _titleController,
                isRequired: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Judul resep wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),

              // Kategori
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Kategori',
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radius),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _selectedCategory,
                        isExpanded: true,
                        icon: const Icon(Icons.keyboard_arrow_down),
                        style: AppTypography.body,
                        items: _categories.map((category) {
                          return DropdownMenuItem<String>(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _selectedCategory = value;
                            });
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),

              // Bahan-bahan
              CustomTextField(
                label: 'Bahan-bahan',
                hint: 'Masukkan bahan, pisahkan dengan enter',
                controller: _ingredientsController,
                maxLines: 5,
                isRequired: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Bahan-bahan wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),

              // Langkah-langkah
              CustomTextField(
                label: 'Langkah-langkah',
                hint: 'Masukkan langkah, pisahkan dengan enter',
                controller: _stepsController,
                maxLines: 5,
                isRequired: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Langkah-langkah wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.md),

              // Catatan
              CustomTextField(
                label: 'Catatan',
                hint: 'Catatan tambahan (opsional)',
                controller: _noteController,
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.xl),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      label: 'Batal',
                      isPrimary: false,
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: CustomButton(
                      label: _isLoading ? 'Menyimpan...' : 'Simpan',
                      onPressed: _isLoading ? null : _saveRecipe,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveRecipe() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final recipe = Recipe(
      title: _titleController.text.trim(),
      category: _selectedCategory,
      ingredients: _ingredientsController.text.trim(),
      steps: _stepsController.text.trim(),
      note: _noteController.text.trim().isNotEmpty
          ? _noteController.text.trim()
          : null,
    );

    final controller = context.read<RecipeController>();
    final success = await controller.addRecipe(recipe);

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Resep berhasil ditambahkan'),
            backgroundColor: AppColors.primary,
          ),
        );
        Navigator.pop(context);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gagal menambahkan resep: ${controller.error}'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    }
  }
}
