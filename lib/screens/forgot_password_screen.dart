import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final bool isDark;

  const ForgotPasswordScreen({super.key, required this.isDark});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailCtrl = TextEditingController(text: 'cammelia@smartbin.id');
  final _newPassCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();
  bool _stepTwo = false;
  bool _obscure1 = true;
  bool _obscure2 = true;

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final cardBg = isDark ? AppColors.darkSurface : AppColors.lightSurface;

    final pass = _newPassCtrl.text;
    final hasMinLen = pass.length >= 8;
    final hasNumber = pass.contains(RegExp(r'[0-9]'));
    final isMatch = pass.isNotEmpty && pass == _confirmPassCtrl.text;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  if (_stepTwo) {
                    setState(() => _stepTwo = false);
                  } else {
                    Navigator.pop(context);
                  }
                },
                style: IconButton.styleFrom(
                  backgroundColor: cardBg,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: isDark ? Colors.white : AppColors.lightText),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: isDark ? AppColors.darkBorder : Colors.white),
                ),
                child: !_stepTwo
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Lupa Password Anda?',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : AppColors.lightText,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Masukkan alamat email terdaftar untuk memverifikasi reset kata sandi.',
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Email',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isDark ? Colors.white : AppColors.lightText,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _emailCtrl,
                            style: TextStyle(fontSize: 13, color: isDark ? Colors.white : AppColors.lightText),
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.email_outlined, size: 18, color: primary),
                              filled: true,
                              fillColor: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            height: 46,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primary,
                                foregroundColor: isDark ? AppColors.darkBg : Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(23)),
                              ),
                              onPressed: () => setState(() => _stepTwo = true),
                              child: const Text('Reset Password', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Password Baru',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : AppColors.lightText,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _newPassCtrl,
                            obscureText: _obscure1,
                            onChanged: (_) => setState(() {}),
                            style: TextStyle(fontSize: 13, color: isDark ? Colors.white : AppColors.lightText),
                            decoration: InputDecoration(
                              hintText: 'Masukkan password baru',
                              prefixIcon: Icon(Icons.lock_outline, size: 18, color: primary),
                              suffixIcon: IconButton(
                                icon: Icon(_obscure1 ? Icons.visibility_off : Icons.visibility, size: 18),
                                onPressed: () => setState(() => _obscure1 = !_obscure1),
                              ),
                              filled: true,
                              fillColor: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'Konfirmasi Password Baru',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : AppColors.lightText,
                            ),
                          ),
                          const SizedBox(height: 6),
                          TextField(
                            controller: _confirmPassCtrl,
                            obscureText: _obscure2,
                            onChanged: (_) => setState(() {}),
                            style: TextStyle(fontSize: 13, color: isDark ? Colors.white : AppColors.lightText),
                            decoration: InputDecoration(
                              hintText: 'Ulangi password baru',
                              prefixIcon: Icon(Icons.lock_outline, size: 18, color: primary),
                              suffixIcon: IconButton(
                                icon: Icon(_obscure2 ? Icons.visibility_off : Icons.visibility, size: 18),
                                onPressed: () => setState(() => _obscure2 = !_obscure2),
                              ),
                              filled: true,
                              fillColor: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                          ),
                          const SizedBox(height: 14),
                          _checkRule('Minimal 8 karakter dengan huruf besar & kecil', hasMinLen, isDark),
                          _checkRule('Mengandung minimal 1 angka (0-9)', hasNumber, isDark),
                          _checkRule('Konfirmasi password sesuai', isMatch, isDark),
                          const SizedBox(height: 18),
                          SizedBox(
                            width: double.infinity,
                            height: 46,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primary,
                                foregroundColor: isDark ? AppColors.darkBg : Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(23)),
                              ),
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Password berhasil diperbarui!')),
                                );
                                Navigator.pop(context);
                              },
                              child: const Text('Simpan Password Baru', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _checkRule(String text, bool valid, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Icon(
            valid ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 14,
            color: valid ? AppColors.success : (isDark ? AppColors.darkSubtext : AppColors.lightSubtext),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 11,
                color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
              ),
            ),
          ),
        ],
      ),
    );
  }
}