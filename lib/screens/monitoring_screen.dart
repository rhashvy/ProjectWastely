import 'package:flutter/material.dart';
import '../models/bin_model.dart';
import '../theme/app_theme.dart';

class MonitoringScreen extends StatelessWidget {
  final bool isDark;
  final List<SmartBin> bins;

  const MonitoringScreen({
    super.key,
    required this.isDark,
    required this.bins,
  });

  @override
  Widget build(BuildContext context) {
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final cardBg = isDark ? AppColors.darkSurface : AppColors.lightSurface;

    final days = ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'];
    final values = [0.45, 0.62, 0.55, 0.80, 0.72, 0.90, 0.65];

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Monitoring & Statistik',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : AppColors.lightText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Grafik volume sampah harian & komposisi kategori',
              style: TextStyle(
                fontSize: 12,
                color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
              ),
            ),
            const SizedBox(height: 18),
            // Kartu Grafik Batang Harian dengan garis bantu & sorotan puncak
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: isDark ? AppColors.darkBorder : Colors.white),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Grafik Sampah Harian',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : AppColors.lightText,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: primary.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Puncak: Sab (90%)',
                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold, color: primary),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 145,
                    child: Stack(
                      children: [
                        // Garis bantu horizontal tipis
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: List.generate(
                            4,
                            (_) => Divider(
                              height: 1,
                              color: (isDark ? AppColors.darkBorder : AppColors.lightBorder).withValues(alpha: 0.35),
                            ),
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: List.generate(days.length, (i) {
                            final isPeak = values[i] >= 0.85;
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  '${(values[i] * 100).toInt()}%',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: isPeak ? FontWeight.bold : FontWeight.w500,
                                    color: isPeak
                                        ? AppColors.danger
                                        : (isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  width: 24,
                                  height: 95 * values[i],
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: isPeak
                                          ? [AppColors.danger, AppColors.danger.withValues(alpha: 0.65)]
                                          : [primary, primary.withValues(alpha: 0.65)],
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  days[i],
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: isDark ? Colors.white : AppColors.lightText,
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // Ornamen Kartu Komposisi Organik vs Anorganik
            Row(
              children: [
                _categoryCard('Sampah Organik', '64%', Icons.eco_rounded, AppColors.success, isDark, cardBg),
                const SizedBox(width: 12),
                _categoryCard('Anorganik / Plastik', '36%', Icons.recycling_rounded, primary, isDark, cardBg),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Riwayat Aktivitas Sensor',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : AppColors.lightText,
              ),
            ),
            const SizedBox(height: 10),
            _historyTile('Smart Bin 01 (Area Utara)', 'Kapasitas mencapai 90% - Perlu pengangkutan', 'Baru saja', AppColors.danger, isDark, cardBg),
            _historyTile('Smart Bin 02 (Area Tengah)', 'Sampah organik terdeteksi (+3 item)', '15 menit lalu', AppColors.warning, isDark, cardBg),
            _historyTile('Smart Bin 03 (Area Selatan)', 'Pengangkutan selesai oleh petugas', '2 jam lalu', AppColors.success, isDark, cardBg),
          ],
        ),
      ),
    );
  }

  Widget _categoryCard(String title, String percent, IconData icon, Color color, bool isDark, Color cardBg) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: isDark ? AppColors.darkBorder : Colors.white),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    percent,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: isDark ? Colors.white : AppColors.lightText,
                    ),
                  ),
                  Text(
                    title,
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
      ),
    );
  }

  Widget _historyTile(String title, String subtitle, String time, Color color, bool isDark, Color cardBg) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: isDark ? AppColors.darkBorder : Colors.white),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.lightText,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 10.5,
              color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
            ),
          ),
        ],
      ),
    );
  }
}
