import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../design_system/colors.dart';
import '../../design_system/typography.dart';
import '../../design_system/spacing.dart';
import '../../controllers/recipe_controller.dart';
import '../widgets/stat_card.dart';
import '../widgets/recipe_card.dart';
import '../widgets/custom_button.dart';
import 'daftar_resep_page.dart';
import 'detail_resep_page.dart';
import 'tambah_resep_page.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  @override
  void initState() {
    super.initState();
    // Load recipes when page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RecipeController>().loadRecipes();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Consumer<RecipeController>(
          builder: (context, controller, child) {
            if (controller.isLoading && controller.recipes.isEmpty) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }

            return RefreshIndicator(
              onRefresh: () => controller.loadRecipes(),
              color: AppColors.primary,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    _buildHeader(),
                    const SizedBox(height: AppSpacing.lg),

                    // Stats Grid
                    _buildStatsGrid(controller),
                    const SizedBox(height: AppSpacing.lg),

                    // Recent Recipes Section
                    _buildRecentRecipesSection(controller),
                    const SizedBox(height: AppSpacing.lg),

                    // Add Recipe Button
                    CustomButton(
                      label: 'Tambah Resep Baru',
                      icon: Icons.add,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TambahResepPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Resep Masakan',
          style: AppTypography.title.copyWith(fontSize: 24),
        ),
        TextButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const DaftarResepPage()),
            );
          },
          child: Text(
            'Daftar Resep',
            style: AppTypography.body.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(RecipeController controller) {
    final stats = controller.stats;

    return Column(
      children: [
        // Row 1: Total Resep and Sarapan
        Row(
          children: [
            Expanded(
              child: StatCard(
                label: 'Total Resep',
                value: stats['Total Resep'] ?? 0,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: StatCard(label: 'Sarapan', value: stats['Sarapan'] ?? 0),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        // Row 2: Makan Siang & Malam and Dessert
        Row(
          children: [
            Expanded(
              child: StatCard(
                label: 'Makan Siang & Malam',
                value:
                    (stats['Makan Siang'] ?? 0) + (stats['Makan Malam'] ?? 0),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: StatCard(label: 'Dessert', value: stats['Dessert'] ?? 0),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRecentRecipesSection(RecipeController controller) {
    final recentRecipes = controller.recentRecipes;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Resep Terbaru', style: AppTypography.section),
        const SizedBox(height: AppSpacing.md),
        if (recentRecipes.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radius),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                Icon(Icons.restaurant_menu, size: 48, color: AppColors.muted),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Belum ada resep',
                  style: AppTypography.body.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: recentRecipes.length,
            separatorBuilder: (context, index) =>
                const SizedBox(height: AppSpacing.sm),
            itemBuilder: (context, index) {
              final recipe = recentRecipes[index];
              return RecipeCard(
                recipe: recipe,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailResepPage(recipe: recipe),
                    ),
                  );
                },
              );
            },
          ),
      ],
    );
  }
}
