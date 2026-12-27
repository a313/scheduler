import 'package:aio/core/utils/util.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/theme/app_fonts.dart';
import 'package:aio/widgets/base/base_scafold_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'flashcard_controller.dart';

/// Entry of the flashcard feature: the list of categories.
class FlashcardPage extends GetView<FlashcardController> {
  const FlashcardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<FlashcardController>(
      builder: (c) {
        return BaseScaffoldAppBar(
          title: 'Flashcard'.tr,
          backgroundColor: context.neutral200,
          body: _body(context, c),
        );
      },
    );
  }

  Widget _body(BuildContext context, FlashcardController c) {
    if (c.loading) return const Center(child: CircularProgressIndicator());
    if (c.categories.isEmpty) return const _EmptyCategories();
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: c.categories.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        final category = c.categories[i];
        return Dismissible(
          key: ValueKey(category.id),
          direction: DismissDirection.endToStart,
          confirmDismiss: (_) => c.onDeleteCategory(category),
          background: _DeleteCategoryBackground(),
          child: _CategoryItem(
            category: category,
            onTap: () => c.onTappedCategory(category),
          ),
        );
      },
    );
  }
}

class _DeleteCategoryBackground extends StatelessWidget {
  const _DeleteCategoryBackground();

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      decoration: BoxDecoration(
        color: context.funcRadicalRed,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Delete'.tr,
            style: AppFonts.pMedium.copyWith(color: context.neutral100),
          ),
          const SizedBox(width: 8),
          Icon(Icons.delete_outline, color: context.neutral100),
        ],
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  const _CategoryItem({required this.category, required this.onTap});

  final FlashcardCategory category;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final total = category.total;
    final remembered = total - category.remaining;
    return Material(
      color: context.neutral100,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: context.neutral300),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: context.bgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.style_outlined, color: context.primaryDark),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: AppFonts.h400.copyWith(color: context.neutral1100),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '@left of @total cards left'.trParams({
                        'left': '${category.remaining}',
                        'total': '$total',
                      }),
                      style: AppFonts.pSuperSmall.copyWith(
                        color: context.neutral800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(
                      value: total == 0 ? 0 : remembered / total,
                      minHeight: 4,
                      color: context.primaryDark,
                      backgroundColor: context.neutral300,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyCategories extends StatelessWidget {
  const _EmptyCategories();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.style_outlined, size: 96, color: context.neutral600),
            const SizedBox(height: 24),
            Text(
              'No flashcard sets yet'.tr,
              textAlign: TextAlign.center,
              style: AppFonts.h400.copyWith(color: context.neutral1100),
            ),
            const SizedBox(height: 8),
            Text(
              'Your flashcard sets will appear here'.tr,
              textAlign: TextAlign.center,
              style: AppFonts.pSmall.copyWith(color: context.neutral700),
            ),
          ],
        ),
      ),
    );
  }
}
