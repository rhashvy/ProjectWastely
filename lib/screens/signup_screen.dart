import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_dialogs.dart';

class SignUpScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback onSignUpSuccess;

  const SignUpScreen({
    super.key,
    required this.isDark,
    required this.onSignUpSuccess,
  });

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _agreed = true;

  void _handleSignUp() {
    final name = _nameCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text;

    if (name.isEmpty || !email.contains('@') || pass.length < 6 || !_agreed) {
      showErrorModal(
        context: context,
        isDark: widget.isDark,
        title: 'Gagal Membuat Akun',
        message:
            'Pastikan seluruh kolom terisi benar atau gunakan email yang belum terdaftar di sistem WASTELY.',
        primaryBtnText: 'Ganti Email',
        secondaryBtnText: 'Masuk ke Akun',
        onSecondaryTap: () => Navigator.pop(context),
      );
      return;
    }

    Navigator.of(context).popUntil((route) => route.isFirst);
    widget.onSignUpSuccess();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    final primary = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
    final cardBg = isDark ? AppColors.darkSurface : AppColors.lightSurface;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                style: IconButton.styleFrom(
                  backgroundColor: cardBg,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: isDark ? Colors.white : AppColors.lightText),
              ),
              const SizedBox(height: 12),
              Text(
                'Buat Akun',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Isi data diri untuk mulai memantau Smart Bin',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                ),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: isDark ? AppColors.darkBorder : Colors.white),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _fieldLabel('Nama Lengkap', isDark),
                    const SizedBox(height: 6),
                    _inputBox(_nameCtrl, 'Cammelia Putri', Icons.person_outline, isDark),
                    const SizedBox(height: 14),
                    _fieldLabel('Email', isDark),
                    const SizedBox(height: 6),
                    _inputBox(_emailCtrl, 'cammelia@smartbin.id', Icons.email_outlined, isDark),
                    const SizedBox(height: 14),
                    _fieldLabel('Password', isDark),
                    const SizedBox(height: 6),
                    _inputBox(
                      _passCtrl,
                      'Minimal 6 karakter',
                      Icons.lock_outline,
                      isDark,
                      obscure: _obscure,
                      suffix: IconButton(
                        icon: Icon(
                          _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                          size: 18,
                          color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                        ),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        SizedBox(
                          width: 22,
                          height: 22,
                          child: Checkbox(
                            value: _agreed,
                            activeColor: primary,
                            onChanged: (v) => setState(() => _agreed = v ?? true),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Saya setuju dengan syarat & ketentuan penggunaan aplikasi WASTELY.',
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                            ),
                          ),
                        ),
                      ],
                    ),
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
                        onPressed: _handleSignUp,
                        child: const Text('Daftar', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: RichText(
                          text: TextSpan(
                            text: 'Sudah punya akun? ',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? AppColors.darkSubtext : AppColors.lightSubtext,
                            ),
                            children: [
                              TextSpan(
                                text: 'Masuk di sini',
                                style: TextStyle(fontWeight: FontWeight.bold, color: primary),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fieldLabel(String text, bool isDark) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: isDark ? Colors.white : AppColors.lightText,
      ),
    );
  }

  Widget _inputBox(
    TextEditingController ctrl,
    String hint,
    IconData icon,
    bool isDark, {
    bool obscure = false,
    Widget? suffix,
  }) {
    return TextField(
      controller: ctrl,
      obscureText: obscure,
      style: TextStyle(fontSize: 13, color: isDark ? Colors.white : AppColors.lightText),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(fontSize: 12.5, color: isDark ? AppColors.darkSubtext.withValues(alpha: 0.6) : AppColors.lightSubtext),
        prefixIcon: Icon(icon, size: 18, color: isDark ? AppColors.darkPrimary : AppColors.lightPrimary),
        suffixIcon: suffix,
        filled: true,
        fillColor: isDark ? AppColors.darkBg : const Color(0xFFF8FAFC),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
      ),
    );
  }
}
