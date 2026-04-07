import 'package:event_tap/core/helper/navigator_helper.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:event_tap/features/auth/presentation/bloc/auth/auth_state.dart';
import 'package:event_tap/features/favorites/presentation/screen/favorite_screen.dart';
import 'package:event_tap/features/followers/presentation/screens/followers_screen.dart';
import 'package:event_tap/features/home/presentation/pages/notifications_screen.dart';
import 'package:event_tap/features/home/presentation/widgets/settings_widgets/profile_sections.dart';
import 'package:event_tap/features/home/presentation/widgets/settings_widgets/settings_divider.dart';
import 'package:event_tap/features/home/presentation/widgets/settings_widgets/settings_section_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: homeAppBar('Settings'),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // profile image and name and email and city section
                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    if (state is AuthAuthenticated) {
                      final u = state.user;
                      return ProfileSections(
                        image: u.photoLink ?? '',
                        accountName: u.name ?? 'Guest',
                        email: u.email ?? '',
                      );
                    }
                    return const ProfileSections(
                      accountName: 'Guest',
                      email: '',
                      image: '',
                    );
                  },
                ),
                const SizedBox(height: 20),
                const SettingsDivider(),
                const SizedBox(height: 18),
                SettingsSectionTile(
                  icon: Icons.favorite_rounded,
                  title: 'Favorite events',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FavoriteScreen()),
                  ),
                ),
                SettingsSectionTile(
                  icon: Icons.event_note_rounded,
                  title: 'My events',
                  onTap: () {},
                ),
                SettingsSectionTile(
                  icon: Icons.event_available_rounded,
                  title: 'Attending events',
                  onTap: () {},
                ),
                SettingsSectionTile(
                  icon: Icons.people_outline_rounded,
                  title: 'Users',
                  onTap: () {
                    NavigatorHelper.push(context, FollowersScreen());
                  },
                ),
                SettingsSectionTile(
                  icon: Icons.person_add_alt_1_rounded,
                  title: 'Invite friend',
                  onTap: () {},
                ),
                SettingsSectionTile(
                  icon: Icons.notifications_active_outlined,
                  title: 'Notifications',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NotificationsScreen(),
                    ),
                  ),
                ),
                SettingsSectionTile(
                  icon: Icons.lock_outline_rounded,
                  title: 'Privacy & security',
                  onTap: () {},
                ),
                SettingsSectionTile(
                  icon: Icons.language_rounded,
                  title: 'Language',
                  onTap: () {},
                ),
                SettingsSectionTile(
                  icon: Icons.help_outline_rounded,
                  title: 'Help & support',
                  onTap: () {},
                ),
                SettingsSectionTile(
                  icon: Icons.info_outline_rounded,
                  title: 'About us',
                  onTap: () {},
                ),
                SettingsSectionTile(
                  icon: Icons.logout_rounded,
                  title: 'Log out',
                  isDestructive: true,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
