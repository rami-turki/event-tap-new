import 'package:event_tap/features/home/data/models/event/event_model.dart';
import 'package:event_tap/features/home/presentation/widgets/event_card.dart';
import 'package:event_tap/features/home/presentation/widgets/places_card.dart';
import 'package:flutter/material.dart';

class PublicEventItem extends StatelessWidget {
  final EventModel event;

  const PublicEventItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return PlacesCard(
      eventImage: event.sliderImgs[0],
      eventTitle: event.name,
      catName: event.categoryName ?? '',
      locationName: event.city,
      date: event.startDate ?? '',
      rate: event.rates,
      description: event.description,
    );
  }
}
