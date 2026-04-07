import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/features/home/data/models/categories/categories_model.dart';
import 'package:event_tap/features/home/data/models/event/event_model.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_event.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_state.dart';
import 'package:event_tap/features/home/presentation/widgets/home_app_bar.dart';
import 'package:event_tap/features/home/presentation/widgets/private_event_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PrivateEventsScreen extends StatefulWidget {
  final int? categoryId;
  const PrivateEventsScreen({super.key, this.categoryId});

  @override
  State<PrivateEventsScreen> createState() => _PrivateEventsScreenState();
}

class _PrivateEventsScreenState extends State<PrivateEventsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PrivateEventsBloc>().add(
      FetchPrivateEvents(categoryId: widget.categoryId, page: 1),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: homeAppBar('Private Events'),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: BlocBuilder<PrivateEventsBloc, PrivateEventsState>(
          builder: (context, state) {
            if (state is PrivateEventsLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.deepPink),
              );
            }
            if (state is PrivateEventsFailure) {
              return Center(child: Text(state.message));
            }
            if (state is PrivateEventsSuccess) {
              return ListView.separated(
                itemCount: state.events.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 10),
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) =>
                    PrivateEventItem(event: state.events[index]),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
