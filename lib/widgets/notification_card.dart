import 'package:flutter/material.dart';
import 'package:corpuz_comprog1/constants.dart';
import 'package:corpuz_comprog1/widgets/custom_text.dart';

class NotificationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String timeAgo;
  final IconData icon;
  final bool isUnread;

  const NotificationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    this.icon = Icons.notifications,
    this.isUnread = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 620),
        child: Card(
          color: isUnread
              ? lpWineBerry.withValues(alpha: 0.65)
              : lpDarkPlum,
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isUnread
                  ? lpWarmAmber
                  : lpRoseCrimson.withValues(alpha: 0.45),
              width: 1,
            ),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 6,
            ),
            leading: Stack(
              clipBehavior: Clip.none,
              children: [
                const CircleAvatar(
                  radius: 20,
                  backgroundColor: lpDeepIndigo,
                  child: Icon(Icons.person, color: lpSoftBlush, size: 22),
                ),
                Positioned(
                  right: -2,
                  bottom: -2,
                  child: CircleAvatar(
                    radius: 11,
                    backgroundColor: lpWarmAmber,
                    child: Icon(icon, color: lpDeepIndigo, size: 13),
                  ),
                ),
              ],
            ),
            title: CustomText(
              text: title,
              fontSize: 14,
              color: lpSoftBlush,
              fontWeight: FontWeight.bold,
              fontFamily: 'Frutiger',
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: CustomText(
                text: subtitle,
                fontSize: 12,
                color: lpSoftBlush.withValues(alpha: 0.85),
                fontFamily: 'Frutiger',
              ),
            ),
            trailing: CustomText(
              text: timeAgo,
              fontSize: 11,
              color: lpWarmAmber,
              fontFamily: 'Frutiger',
            ),
          ),
        ),
      ),
    );
  }
}