import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_dialogs.dart';
import '../widgets/plant_avatar.dart';

class ProfileScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  final String userName;
  final String userEmail;
  final String selectedPlantId;
  final Function(String newName, String newPlantId) onUpdateProfile;
  final VoidCallback onLogout;

  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
    required this.userName,
    required this.userEmail,
    required this.selectedPlantId,
    required this.onUpdateProfile,
    required this.onLogout,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late TextEditingController _nameCtrl;
  late String _currentPlant;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.userName);
    _currentPlant = widget.selectedPlantId;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final cardBg = isDark ? AppColors.darkSurface : AppColors.lightSurface;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pengaturan Profil',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : AppColors.lightText,
              ),
            ),
            const SizedBox(height: 16),
            // Kartu Profil Utama
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: isDark ? AppColors.darkBorder : Colors.white),
              ),
              child: Column(
                children: [
                  PlantAvatarWidget(plantId: _currentPlant, size: 74),
                  const SizedBox(height: 12),
                  Text(
                    _nameCtrl.text,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : AppColors.lightText,
                    ),
                  ),
                  Text(
                    widget.userEmail,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Pilih 7 Avatar Tanaman',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : AppColors.lightText,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: plantAvatars.map((plant) {
                      final selected = plant.id == _currentPlant;
                      return GestureDetector(
                        onTap: () {
                          setState(() => _currentPlant = plant.id);
                          widget.onUpdateProfile(_nameCtrl.text.trim(), _currentPlant);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: selected ? primary : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: PlantAvatarWidget(plantId: plant.id, size: 46),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _nameCtrl,
                    style: TextStyle(fontSize: 13, color: isDark ? Colors.white : AppColors.lightText),
                    decoration: InputDecoration(
                      labelText: 'Nama Tampilan',
                      prefixIcon: Icon(Icons.person_outline, color: primary),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: isDark ? AppColors.darkBg : Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
                      ),
                      onPressed: () {
                        widget.onUpdateProfile(_nameCtrl.text.trim(), _currentPlant);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Profil berhasil diperbarui!')),
                        );
                      },
                      child: const Text('Simpan Perubahan', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            // Pengaturan Tema
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: isDark ? AppColors.darkBorder : Colors.white),
              ),
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Mode Gelap (Dark Mode)',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : AppColors.lightText,
                  ),
                ),
                value: isDark,
                activeThumbColor: primary,
                onChanged: (_) => widget.onToggleTheme(),
              ),
            ),
            const SizedBox(height: 14),
            // Tombol Keluar
            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.danger,
                  side: const BorderSide(color: AppColors.danger),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
                onPressed: () async {
                  final confirm = await showLogoutConfirmation(context: context, isDark: isDark);
                  if (confirm == true) {
                    widget.onLogout();
                  }
                },
                icon: const Icon(Icons.logout_rounded, size: 18),
                label: const Text('Keluar dari Akun', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
