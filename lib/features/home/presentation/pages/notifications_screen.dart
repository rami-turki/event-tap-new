import 'dart:math' show max;

import 'package:event_tap/core/theme/app_screen_background.dart';
import 'package:event_tap/core/utils/colors.dart';
import 'package:event_tap/core/widgets/loading_shimmers.dart';
import 'package:event_tap/core/widgets/custom_snack_bars.dart';
import 'package:event_tap/features/home/presentation/bloc/Notifications/notifications_bloc.dart';
import 'package:event_tap/features/home/presentation/bloc/Notifications/notifications_event.dart';
import 'package:event_tap/features/home/presentation/bloc/Notifications/notifications_state.dart';
import 'package:event_tap/features/home/presentation/widgets/home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _formatDate(String value) {
    final parsed = DateTime.tryParse(value);
    if (parsed == null) return value;
    return '${parsed.day.toString().padLeft(2, '0')}/'
        '${parsed.month.toString().padLeft(2, '0')}/'
        '${parsed.year}';
  }

  @override
  void initState() {
    super.initState();
    context.read<NotificationsBloc>().add(FetchNotifications());
  }

  Future<void> _onRefreshNotifications() async {
    final bloc = context.read<NotificationsBloc>();
    bloc.add(const RefreshNotifications());
    try {
      await bloc.stream
          .firstWhere(
            (s) =>
                s is NotificationsSuccess ||
                s is NotificationsFailure ||
                s is NotificationsEmpty,
          )
          .timeout(const Duration(seconds: 45));
    } catch (_) {}
  }

  Widget _notificationsBody(BuildContext context, NotificationsState state) {
    if (state is NotificationsLoading || state is NotificationsInitial) {
      final h = max(420.0, MediaQuery.sizeOf(context).height - 120);
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: h, child: const NotificationsListShimmer()),
        ],
      );
    }
    if (state is NotificationsSuccess) {
      return ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        itemCount: state.notifications.length,
        separatorBuilder: (context, index) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = state.notifications[index];
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: AppColors.lightPink.withValues(alpha: 0.45),
              border: Border.all(
                color: Colors.red.withValues(alpha: 0.18),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              splashColor: Colors.red.withValues(alpha: 0.10),
              leading: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_active_rounded,
                  color: Colors.red,
                  size: 28,
                ),
              ),
              title: Text(
                item.msg,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  fontSize: 14,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  _formatDate(item.createdAt),
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.55),
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          );
        },
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: state is NotificationsEmpty
                  ? Text(
                      'No notifications found',
                      style: TextStyle(
                        color: AppColors.secondary.withValues(alpha: 0.85),
                      ),
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        (state as NotificationsFailure).message,
                        style: TextStyle(
                          color: AppColors.secondary.withValues(alpha: 0.85),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: homeAppBar('Notifications'),
      body: AppScreenBackground.body(
        child: BlocConsumer<NotificationsBloc, NotificationsState>(
          listener: (context, state) {
            if (state is NotificationsFailure) {
              failureSnackBar(context: context, message: state.message);
            }
          },
          builder: (context, state) {
            return RefreshIndicator(
              onRefresh: _onRefreshNotifications,
              child: _notificationsBody(context, state),
            );
          },
        ),
      ),
    );
  }
}
