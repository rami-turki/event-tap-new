import 'package:event_tap/features/home/data/models/event/event_model.dart';
import 'package:event_tap/features/home/presentation/widgets/event_card.dart';
import 'package:flutter/material.dart';

class PrivateEventItem extends StatelessWidget {
  final EventModel event;

  const PrivateEventItem({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return EventCard(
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
