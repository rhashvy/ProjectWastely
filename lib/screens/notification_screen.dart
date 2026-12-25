import 'package:flutter/material.dart';
import '../models/bin_model.dart';
import '../theme/app_theme.dart';

class NotificationScreen extends StatelessWidget {
  final bool isDark;
  final List<AppNotification> notifications;
  final List<SmartBin> bins;
  final Function(String binId) onConfirmPickup;
  final VoidCallback onMarkAllRead;

  const NotificationScreen({
    super.key,
    required this.isDark,
    required this.notifications,
    required this.bins,
    required this.onConfirmPickup,
    required this.onMarkAllRead,
  });

  @override
  Widget build(BuildContext context) {
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final cardBg = isDark ? AppColors.darkSurface : AppColors.lightSurface;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Notifikasi & Peringatan',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.lightText,
                  ),
                ),
                TextButton(
                  onPressed: onMarkAllRead,
                  child: Text(
                    'Tandai Dibaca',
                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: primary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...notifications.map((notif) {
              final color = notif.type == 'danger'
                  ? AppColors.danger
                  : (notif.type == 'warning' ? AppColors.warning : AppColors.success);
              final targetBin = bins.firstWhere(
                (b) => b.id == notif.binId,
                orElse: () => bins.first,
              );

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: !notif.isRead
                        ? color.withValues(alpha: 0.5)
                        : (isDark ? AppColors.darkBorder : Colors.white),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            notif.type == 'danger'
                                ? Icons.warning_amber_rounded
                                : Icons.notifications_active_outlined,
                            color: color,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notif.title,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.white : AppColors.lightText,
                                ),
                              ),
                              Text(
                                notif.time,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      notif.description,
                      style: TextStyle(
                        fontSize: 12,
                        color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                      ),
                    ),
                    if (targetBin.percentage >= 85) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 38,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: isDark ? AppColors.darkBg : Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          ),
                          onPressed: () {
                            onConfirmPickup(targetBin.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('${targetBin.id} berhasil dikosongkan (0%)!')),
                            );
                          },
                          icon: const Icon(Icons.check_circle_outline, size: 16),
                          label: const Text(
                            'Konfirmasi Pengangkutan',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
