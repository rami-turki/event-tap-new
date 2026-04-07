import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_event.dart';
import 'package:event_tap/features/home/presentation/bloc/PrivateEvents/private_events_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExHomePage extends StatefulWidget {
  const ExHomePage({super.key});

  @override
  State<ExHomePage> createState() => _HomePageState();
}

class _HomePageState extends State<ExHomePage> {
  @override
  void initState() {
    super.initState();
    context.read<PrivateEventsBloc>().add(const FetchPrivateEvents());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
        centerTitle: true,
        backgroundColor: AppColors.deepPink,
        foregroundColor: Colors.white,
      ),
      body: BlocBuilder<PrivateEventsBloc, PrivateEventsState>(
        builder: (context, state) {
          if (state is PrivateEventsLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.deepPink),
            );
          }

          if (state is PrivateEventsFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline_rounded,
                    size: 64,
                    color: AppColors.deepRed,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      context.read<PrivateEventsBloc>().add(
                        const FetchPrivateEvents(),
                      );
                    },
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          if (state is PrivateEventsEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.event_busy_rounded,
                    size: 64,
                    color: AppColors.gray,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No events found',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            );
          }

          if (state is PrivateEventsSuccess ||
              state is PrivateEventsLoadingMore) {
            final events = state is PrivateEventsSuccess
                ? state.events
                : (state as PrivateEventsLoadingMore).events;
            final isLoadingMore = state is PrivateEventsLoadingMore;

            return RefreshIndicator(
              color: AppColors.deepPink,
              onRefresh: () async {
                context.read<PrivateEventsBloc>().add(
                  const RefreshPrivateEvents(),
                );
              },
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: events.length + (isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == events.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.deepPink,
                        ),
                      ),
                    );
                  }

                  final event = events[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        // TODO: Navigate to event details
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            child: Image.network(
                              event.sliderImgs.first,
                              height: 150,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                height: 150,
                                color: AppColors.lightGray,
                                child: const Icon(
                                  Icons.image_not_supported_rounded,
                                  size: 48,
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  event.name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on_outlined,
                                      size: 16,
                                      color: AppColors.deepPink,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      event.city,
                                      style: TextStyle(color: AppColors.gray),
                                    ),
                                    const Spacer(),
                                    Icon(
                                      Icons.people_outline_rounded,
                                      size: 16,
                                      color: AppColors.deepPink,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${event.attendeesCount}',
                                      style: TextStyle(color: AppColors.gray),
                                    ),
                                  ],
                                ),
                                if (event.startDate != null) ...[
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.calendar_today_outlined,
                                        size: 16,
                                        color: AppColors.deepPink,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        event.startDate!,
                                        style: TextStyle(
                                          color: AppColors.gray,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
