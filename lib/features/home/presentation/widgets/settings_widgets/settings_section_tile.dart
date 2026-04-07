import 'package:event_tap/core/utils/colors.dart';
import 'package:flutter/material.dart';

/// Compact settings row: accent strip, icon chip, title, chevron.
class SettingsSectionTile extends StatelessWidget {
  const SettingsSectionTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
    this.iconColor,
    this.iconBackgroundColor,
    this.trailing,
    this.isDestructive = false,
  });

  final IconData icon;
  final String title;
  final VoidCallback? onTap;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final Widget? trailing;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final Color resolvedIconColor = iconColor ??
        (isDestructive ? AppColors.red : AppColors.deepPink);
    final Color resolvedBg = iconBackgroundColor ??
        (isDestructive
            ? AppColors.lightRed.withValues(alpha: 0.45)
            : AppColors.lightPink.withValues(alpha: 0.35));
    final Color titleColor = isDestructive ? AppColors.red : Colors.black87;
    const double radius = 12;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(radius),
          splashColor: AppColors.deepPink.withValues(alpha: 0.08),
          highlightColor: AppColors.lightPink.withValues(alpha: 0.25),
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(radius),
              color: AppColors.white,
              border: Border.all(
                color: AppColors.deepPink.withValues(alpha: 0.08),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepPink.withValues(alpha: 0.06),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(radius),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 3.5,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: isDestructive
                              ? [
                                  AppColors.softRed,
                                  AppColors.lightRed,
                                ]
                              : [
                                  AppColors.deepPink,
                                  AppColors.hotPink,
                                ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 8, 8, 8),
                        child: Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: resolvedBg,
                                border: Border.all(
                                  color: resolvedIconColor.withValues(alpha: 0.12),
                                ),
                              ),
                              child: Icon(
                                icon,
                                color: resolvedIconColor,
                                size: 19,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: -0.2,
                                  color: titleColor,
                                ),
                              ),
                            ),
                            trailing ??
                                Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.black.withValues(alpha: 0.04),
                                  ),
                                  child: Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    size: 12,
                                    color: Colors.black.withValues(alpha: 0.35),
                                  ),
                                ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
