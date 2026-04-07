import 'package:event_tap/core/helper/navigator_helper.dart';
import 'package:event_tap/features/home/data/models/categories/categories_model.dart';
import 'package:event_tap/features/home/presentation/pages/private_events_screen.dart';
import 'package:event_tap/features/home/presentation/widgets/cats_card.dart';
import 'package:flutter/material.dart';

class CatsListView extends StatelessWidget {
  final List<CategoriesModel> categories;
  const CatsListView({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,

        itemCount: categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          return CatsCard(
            onTap: () => NavigatorHelper.push(
              context,
              PrivateEventsScreen(categoryId: categories[index].id),
            ),
            image: categories[index].thumb_img ?? '',
            title: categories[index].name ?? '',
          );
        },
      ),
    );
  }
}
