import 'package:flutter/material.dart';
import '../models/bin_model.dart';
import '../theme/app_theme.dart';
import '../widgets/plant_avatar.dart';

class DashboardScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  final String userName;
  final String selectedPlantId;
  final List<SmartBin> bins;
  final int unreadNotifCount;
  final VoidCallback onSimulateWaste;
  final Function(String binId)? onEmptyBin;
  final VoidCallback onTapNotifBell;
  final VoidCallback onTapProfile;

  const DashboardScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
    required this.userName,
    required this.selectedPlantId,
    required this.bins,
    required this.unreadNotifCount,
    required this.onSimulateWaste,
    this.onEmptyBin,
    required this.onTapNotifBell,
    required this.onTapProfile,
  });

  @override
  Widget build(BuildContext context) {
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final cardBg = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final fullBins = bins.where((b) => b.percentage >= 85).length;
    final avgPercent = bins.isEmpty
        ? 0
        : (bins.map((b) => b.percentage).reduce((a, b) => a + b) / bins.length).round();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Profil + Ornamen Status Online + Notifikasi + Theme Toggle
            Row(
              children: [
                GestureDetector(
                  onTap: onTapProfile,
                  child: Stack(
                    children: [
                      PlantAvatarWidget(plantId: selectedPlantId, size: 48),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 13,
                          height: 13,
                          decoration: BoxDecoration(
                            color: AppColors.success,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isDark ? AppColors.darkBg : AppColors.lightBg,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Halo, $userName 👋',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : AppColors.lightText,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            'Sensor IoT Taman • Online',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onToggleTheme,
                  style: IconButton.styleFrom(
                    backgroundColor: cardBg,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(color: isDark ? AppColors.darkBorder : Colors.white),
                    ),
                  ),
                  icon: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    size: 20,
                    color: primary,
                  ),
                ),
                const SizedBox(width: 6),
                Stack(
                  children: [
                    IconButton(
                      onPressed: onTapNotifBell,
                      style: IconButton.styleFrom(
                        backgroundColor: cardBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(color: isDark ? AppColors.darkBorder : Colors.white),
                        ),
                      ),
                      icon: Icon(Icons.notifications_outlined, size: 20, color: primary),
                    ),
                    if (unreadNotifCount > 0)
                      Positioned(
                        right: 6,
                        top: 6,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColors.danger,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '$unreadNotifCount',
                            style: const TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 18),
            // Banner Utama dengan Ornamen Lingkaran Transparan
            Container(
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: isDark
                      ? [const Color(0xFF1C2541), const Color(0xFF28385E)]
                      : [const Color(0xFF166534), const Color(0xFF15803D)],
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: (isDark ? Colors.black : const Color(0xFF166534)).withValues(alpha: 0.22),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -24,
                    top: -24,
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.08),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 28,
                    bottom: -36,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.06),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Text(
                                  'WASTELY MONITORING',
                                  style: TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                fullBins > 0
                                    ? '$fullBins Smart Bin Perlu Diangkut!'
                                    : 'Semua Smart Bin Terkendali',
                                style: const TextStyle(
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Pemantauan kapasitas ultrasonik real-time',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: Colors.white.withValues(alpha: 0.82),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
                          ),
                          child: const Icon(Icons.delete_sweep_rounded, color: Colors.white, size: 34),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // 3 Kartu Ringkasan Mini (Ornamen Statistik Cepat)
            Row(
              children: [
                _miniMetric('Total Unit', '${bins.length} Tong', Icons.sensors_rounded, primary, isDark, cardBg),
                const SizedBox(width: 10),
                _miniMetric(
                  'Status Penuh',
                  '$fullBins Unit',
                  Icons.warning_amber_rounded,
                  fullBins > 0 ? AppColors.danger : AppColors.success,
                  isDark,
                  cardBg,
                ),
                const SizedBox(width: 10),
                _miniMetric('Rata-rata', '$avgPercent%', Icons.pie_chart_outline_rounded, AppColors.warning, isDark, cardBg),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Daftar Smart Bin Taman',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : AppColors.lightText,
                  ),
                ),
                InkWell(
                  onTap: onSimulateWaste,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: primary.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.add_circle_outline, size: 15, color: primary),
                        const SizedBox(width: 4),
                        Text(
                          'Simulasi +10%',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: primary),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...bins.map((bin) => _buildBinCard(context, bin, isDark, cardBg, primary)),
          ],
        ),
      ),
    );
  }

  Widget _miniMetric(String label, String value, IconData icon, Color accent, bool isDark, Color cardBg) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? AppColors.darkBorder : Colors.white),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 17, color: accent),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : AppColors.lightText,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBinCard(BuildContext context, SmartBin bin, bool isDark, Color cardBg, Color primary) {
    final isFull = bin.percentage >= 85;
    final isWarning = bin.percentage >= 60 && bin.percentage < 85;
    final statusColor = isFull
        ? AppColors.danger
        : (isWarning ? AppColors.warning : AppColors.success);

    return GestureDetector(
      onTap: () => _showBinDetailSheet(context, bin, isDark, cardBg, primary, statusColor),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isFull
                ? AppColors.danger.withValues(alpha: 0.55)
                : (isDark ? AppColors.darkBorder : Colors.white),
            width: isFull ? 1.4 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.16 : 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                // Ilustrasi visual level isi tong sampah mini
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: statusColor.withValues(alpha: 0.3)),
                  ),
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      FractionallySizedBox(
                        heightFactor: (bin.percentage / 100).clamp(0.08, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      Center(
                        child: Icon(Icons.delete_outline_rounded, color: statusColor, size: 24),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            bin.id,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : AppColors.lightText,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            Icons.wifi_tethering_rounded,
                            size: 13,
                            color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary,
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            size: 12.5,
                            color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            '${bin.location} • ${bin.itemCount} item',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${bin.percentage}% • ${bin.statusLabel}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: bin.percentage / 100,
                minHeight: 8,
                backgroundColor: isDark ? AppColors.darkBg : const Color(0xFFE2E8F0),
                valueColor: AlwaysStoppedAnimation<Color>(statusColor),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBinDetailSheet(
    BuildContext context,
    SmartBin bin,
    bool isDark,
    Color cardBg,
    Color primary,
    Color statusColor,
  ) {
    final weightKg = (bin.itemCount * 0.18).toStringAsFixed(1);
    showModalBottomSheet(
      context: context,
      backgroundColor: cardBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(Icons.delete_rounded, color: statusColor, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bin.id,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : AppColors.lightText,
                        ),
                      ),
                      Text(
                        bin.location,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${bin.percentage}%',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: statusColor),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _sensorChip('Estimasi Berat', '$weightKg kg', Icons.scale_outlined, isDark),
                const SizedBox(width: 10),
                _sensorChip('Suhu Tong', '28°C', Icons.thermostat_outlined, isDark),
                const SizedBox(width: 10),
                _sensorChip('Baterai IoT', '94%', Icons.battery_charging_full_rounded, isDark),
              ],
            ),
            const SizedBox(height: 20),
            if (onEmptyBin != null)
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: isDark ? AppColors.darkBg : Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(23)),
                  ),
                  onPressed: () {
                    onEmptyBin!(bin.id);
                    Navigator.pop(ctx);
                  },
                  icon: const Icon(Icons.cleaning_services_rounded, size: 18),
                  label: const Text('Kosongkan Tong Sekarang (Reset 0%)', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _sensorChip(String label, String val, IconData icon, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkBg : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, size: 18, color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary),
            const SizedBox(height: 6),
            Text(
              val,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : AppColors.lightText,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
