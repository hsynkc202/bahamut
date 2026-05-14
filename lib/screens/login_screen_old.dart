import 'package:flutter/material.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../l10n/app_localizations.dart';
import 'register_screen.dart';
import 'dashboard_screen.dart';

// Phone login dialog widget - Controller'ları güvenli şekilde yönetir
class _PhoneLoginDialog extends StatefulWidget {
  final AppLocalizations l10n;
  final Future<void> Function(String phoneNumber) onSendOTP;

  const _PhoneLoginDialog({
    required this.l10n,
    required this.onSendOTP,
  });

  @override
  State<_PhoneLoginDialog> createState() => _PhoneLoginDialogState();
}

class _PhoneLoginDialogState extends State<_PhoneLoginDialog> {
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  CountryCode _selectedCountryCode = CountryCode.fromCode('TR');
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF212121),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Başlık
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        widget.l10n.phoneLoginTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        color: Colors.white.withOpacity(0.7),
                      ),
                      onPressed: _isLoading ? null : () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Alt başlık
                Text(
                  widget.l10n.phoneLoginSubtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 24),
                // Telefon numarası input
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                    labelText: widget.l10n.phoneLabel,
                    labelStyle: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                    hintText: widget.l10n.phoneHint,
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 14,
                    ),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.only(left: 8.0, top: 12.0, bottom: 12.0),
                      child: CountryCodePicker(
                        onChanged: (CountryCode countryCode) {
                          if (!mounted) return;
                          setState(() {
                            _selectedCountryCode = countryCode;
                          });
                        },
                        initialSelection: 'TR',
                        favorite: ['+90', 'TR'],
                        showCountryOnly: false,
                        showOnlyCountryWhenClosed: false,
                        alignLeft: false,
                        textStyle: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                        dialogTextStyle: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        searchDecoration: InputDecoration(
                          hintText: widget.l10n.searchCountry,
                          hintStyle: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 14,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.white.withOpacity(0.7),
                          ),
                          filled: true,
                          fillColor: const Color(0xFF2D2D2D),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: Colors.white.withOpacity(0.1),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: Colors.red,
                              width: 2,
                            ),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        dialogBackgroundColor: const Color(0xFF212121),
                        flagDecoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                        ),
                        padding: EdgeInsets.zero,
                        showFlag: true,
                        showFlagDialog: true,
                        hideMainText: false,
                        showDropDownButton: true,
                        boxDecoration: BoxDecoration(
                          color: const Color(0xFF2D2D2D),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    filled: true,
                    fillColor: const Color(0xFF2D2D2D),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 1,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return widget.l10n.validationPhoneRequired;
                    }
                    final phoneRegex = RegExp(r'^[0-9]+$');
                    if (!phoneRegex.hasMatch(value.trim())) {
                      return 'Telefon numarası sadece rakam içermelidir';
                    }
                    if (_selectedCountryCode.code == 'TR') {
                      final phoneNumber = value.trim();
                      if (phoneNumber.length != 10) {
                        return 'Telefon numarası 10 haneli olmalıdır';
                      }
                      if (!phoneNumber.startsWith('5')) {
                        return 'Türkiye telefon numaraları 5 ile başlamalıdır';
                      }
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                // Butonlar
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: _isLoading ? null : () {
                          Navigator.of(context).pop();
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          widget.l10n.cancel,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : () async {
                          if (!mounted) return;
                          if (_formKey.currentState!.validate()) {
                            final fullPhoneNumber = '${_selectedCountryCode.dialCode}${_phoneController.text.trim()}';
                            
                            if (!mounted) return;
                            setState(() {
                              _isLoading = true;
                            });
                            
                            await widget.onSendOTP(fullPhoneNumber);
                            
                            if (!mounted) return;
                            setState(() {
                              _isLoading = false;
                            });
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : Text(
                                widget.l10n.sendCode,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Email login dialog widget - Controller'ları güvenli şekilde yönetir
class _EmailLoginDialog extends StatefulWidget {
  final AppLocalizations l10n;
  final Future<void> Function(String email, String password) onLogin;

  const _EmailLoginDialog({
    required this.l10n,
    required this.onLogin,
  });

  @override
  State<_EmailLoginDialog> createState() => _EmailLoginDialogState();
}

class _EmailLoginDialogState extends State<_EmailLoginDialog> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF212121),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Başlık
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        widget.l10n.emailLoginTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.close,
                        color: Colors.white.withOpacity(0.7),
                      ),
                      onPressed: _isLoading ? null : () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Email input
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                    labelText: widget.l10n.emailOnlyLabel,
                    labelStyle: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                    hintText: widget.l10n.emailHint,
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 14,
                    ),
                    prefixIcon: const Icon(
                      Icons.email_outlined,
                      color: Colors.red,
                    ),
                    filled: true,
                    fillColor: const Color(0xFF2D2D2D),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 1,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return widget.l10n.validationEmailRequired;
                    }
                    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
                    if (!emailRegex.hasMatch(value.trim())) {
                      return widget.l10n.validationEmailInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                // Password input
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                  decoration: InputDecoration(
                    labelText: widget.l10n.passwordLabel,
                    labelStyle: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                    hintText: widget.l10n.passwordHint,
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 14,
                    ),
                    prefixIcon: const Icon(
                      Icons.lock_outline,
                      color: Colors.red,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Colors.white.withOpacity(0.7),
                      ),
                      onPressed: () {
                        if (!mounted) return;
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    filled: true,
                    fillColor: const Color(0xFF2D2D2D),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withOpacity(0.1),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.red,
                        width: 1,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 16,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return widget.l10n.validationPasswordRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                // Butonlar
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: _isLoading ? null : () {
                          Navigator.of(context).pop();
                        },
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          widget.l10n.cancel,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : () async {
                          if (!context.mounted) return;
                          if (_formKey.currentState!.validate()) {
                            if (!mounted) return;
                            setState(() {
                              _isLoading = true;
                            });
                            
                            try {
                              await widget.onLogin(
                                _emailController.text.trim(),
                                _passwordController.text,
                              );
                            } finally {
                              if (mounted) {
                                setState(() {
                                  _isLoading = false;
                                });
                              }
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : Text(
                                widget.l10n.signIn,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.black,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: Text(
          l10n.loginAppBarTitle,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              // Logo/Başlık
              Text(
                'Bahamut',
                style: GoogleFonts.poppins(
                  color: const Color(0xFFbf0000),
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),
              // Başlık
              Text(
                l10n.loginTitle,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.loginSubtitle,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              // E-posta ile Giriş Butonu
              ElevatedButton.icon(
                onPressed: _isLoading ? null : () {
                  _showEmailLoginDialog(context);
                },
                icon: const Icon(Icons.mail_outline, size: 24),
                label: Text(
                  l10n.loginWithEmail,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                  disabledBackgroundColor: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 20),
              // Telefon ile Giriş Butonu
              ElevatedButton.icon(
                onPressed: _isLoading ? null : () {
                  _showPhoneLoginDialog(context);
                },
                icon: const Icon(Icons.phone_outlined, size: 24),
                label: Text(
                  l10n.loginWithPhone,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[900],
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: Colors.grey[800]!, width: 1.5),
                  ),
                  elevation: 0,
                  disabledBackgroundColor: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 50),
              // Ayırıcı
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: Colors.white.withOpacity(0.2),
                      thickness: 1,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      l10n.or,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 14,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: Colors.white.withOpacity(0.2),
                      thickness: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              // Kayıtlı değil misin?
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    l10n.notRegistered,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: _isLoading ? null : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegisterScreen(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(
                      l10n.registerLink,
                      style: const TextStyle(
                        color: Colors.red,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _showEmailLoginDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // Ana context'i sakla (dialog context değil)
    final mainContext = context;

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return _EmailLoginDialog(
          l10n: l10n,
          onLogin: (email, password) async {
            // Önce dialog'u kapat
            if (dialogContext.mounted) {
              Navigator.of(dialogContext).pop();
            }
            // Sonra login işlemini yap (ana context ile)
            await _loginWithEmail(mainContext, email, password);
          },
        );
      },
    );
  }

  void _showPhoneLoginDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return _PhoneLoginDialog(
          l10n: l10n,
          onSendOTP: (phoneNumber) async {
            await _sendOTPForLogin(context, phoneNumber);
            if (context.mounted) {
              Navigator.of(dialogContext).pop();
            }
          },
        );
      },
    );
  }

  Future<void> _sendOTPForLogin(BuildContext context, String phoneNumber) async {
    try {
      if (!Supabase.instance.isInitialized) {
        throw Exception('Supabase bağlantısı kurulamadı');
      }

      final supabase = Supabase.instance.client;
      
      // Önce veritabanında telefon numarası var mı kontrol et
      bool phoneExists = false;
      try {
        final userCheck = await supabase
            .from('users')
            .select('phone')
            .eq('phone', phoneNumber)
            .maybeSingle();
        
        if (userCheck != null) {
          phoneExists = true;
        }
      } catch (e) {
        // Veritabanı kontrolü hatası
        debugPrint('Telefon kontrolü hatası: $e');
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          if (l10n != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.errorPhoneCheckFailed),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 4),
              ),
            );
          }
        }
        return;
      }
      
      // Telefon numarası kayıtlı değilse SMS gönderme
      if (!phoneExists) {
        if (mounted) {
          final l10n = AppLocalizations.of(context);
          if (l10n != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.errorPhoneNotRegistered),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 4),
              ),
            );
          }
        }
        return;
      }
      
      // Telefon numarası kayıtlıysa SMS gönder
      await supabase.auth.signInWithOtp(phone: phoneNumber);

      if (mounted) {
        await _showOTPVerificationDialog(context, phoneNumber);
      }
    } catch (e) {
      
      String errorMessage = 'SMS gönderilirken bir hata oluştu';
      String errorDetails = '';
      
      final errorString = e.toString().toLowerCase();
      
      // Detaylı hata analizi
      if (errorString.contains('invalid phone number') || 
          errorString.contains('phone number') && errorString.contains('invalid')) {
        errorMessage = 'Geçersiz telefon numarası formatı';
        errorDetails = 'Lütfen telefon numaranızı doğru formatta girin (örn: +905551234567)';
      } else if (errorString.contains('rate limit') || 
                 errorString.contains('too many requests') ||
                 errorString.contains('rate_limit_exceeded')) {
        errorMessage = 'Çok fazla deneme yapıldı';
        errorDetails = 'Güvenlik nedeniyle SMS gönderimi geçici olarak kısıtlandı. Lütfen 5-10 dakika sonra tekrar deneyin.';
      } else if (errorString.contains('network') || 
                 errorString.contains('connection') ||
                 errorString.contains('timeout')) {
        errorMessage = 'İnternet bağlantı hatası';
        errorDetails = 'İnternet bağlantınızı kontrol edin ve tekrar deneyin.';
      } else if (errorString.contains('unauthorized') || 
                 errorString.contains('api key') ||
                 errorString.contains('authentication')) {
        errorMessage = 'Sunucu yapılandırma hatası';
        errorDetails = 'SMS servisi yapılandırılmamış olabilir. Lütfen destek ekibiyle iletişime geçin.';
      } else if (errorString.contains('not found') || 
                 errorString.contains('404')) {
        errorMessage = 'Servis bulunamadı';
        errorDetails = 'SMS servisi şu anda kullanılamıyor. Lütfen daha sonra tekrar deneyin.';
      } else if (errorString.contains('server error') || 
                 errorString.contains('500') ||
                 errorString.contains('internal')) {
        errorMessage = 'Sunucu hatası';
        errorDetails = 'Sunucuda geçici bir sorun var. Lütfen birkaç dakika sonra tekrar deneyin.';
      } else {
        // Bilinmeyen hata - tam detayları göster
        errorMessage = 'SMS gönderilemedi';
        errorDetails = 'Hata: ${e.toString()}';
      }

      if (mounted) {
        // Önce kısa mesaj
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  errorMessage,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                if (errorDetails.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    errorDetails,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ],
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 8),
            action: SnackBarAction(
              label: 'Tamam',
              textColor: Colors.white,
              onPressed: () {},
            ),
          ),
        );
      }
    }
  }

  Future<void> _showOTPVerificationDialog(BuildContext context, String phoneNumber) async {
    final l10n = AppLocalizations.of(context)!;
    final otpController = TextEditingController();
    bool isResending = false;
    bool isVerifying = false;

    try {
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext dialogContext) {
          return StatefulBuilder(
            builder: (context, setDialogState) {
              return AlertDialog(
              backgroundColor: Colors.grey[900],
              title: Text(
                l10n.phoneVerificationTitle,
                style: const TextStyle(color: Colors.white),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    l10n.phoneVerificationMessage(phoneNumber),
                    style: TextStyle(color: Colors.white.withOpacity(0.8)),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: otpController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      letterSpacing: 8,
                    ),
                    maxLength: 6,
                    decoration: InputDecoration(
                      hintText: '000000',
                      hintStyle: TextStyle(
                        color: Colors.white.withOpacity(0.3),
                        letterSpacing: 8,
                      ),
                      filled: true,
                      fillColor: Colors.grey[800],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[700]!),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[700]!),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.red, width: 2),
                      ),
                      counterText: '',
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: isResending ? null : () async {
                      if (!context.mounted) return;
                      setDialogState(() {
                        isResending = true;
                      });
                      try {
                        final supabase = Supabase.instance.client;
                        await supabase.auth.signInWithOtp(phone: phoneNumber);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(l10n.newCodeSent),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      } catch (e) {
                        String errorMsg = 'Kod gönderilemedi';
                        String errorDetail = '';
                        
                        final errorString = e.toString().toLowerCase();
                        if (errorString.contains('rate limit') || 
                            errorString.contains('too many requests')) {
                          errorMsg = 'Çok fazla deneme';
                          errorDetail = 'Lütfen birkaç dakika sonra tekrar deneyin.';
                        } else if (errorString.contains('invalid phone')) {
                          errorMsg = 'Geçersiz telefon numarası';
                        } else {
                          errorDetail = e.toString();
                        }
                        
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    errorMsg,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  if (errorDetail.isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      errorDetail,
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ],
                              ),
                              backgroundColor: Colors.red,
                              duration: const Duration(seconds: 6),
                            ),
                          );
                        }
                      } finally {
                        if (context.mounted) {
                          setDialogState(() {
                            isResending = false;
                          });
                        }
                      }
                    },
                    child: Text(
                      isResending ? l10n.sendingCode : l10n.resendCode,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: isVerifying ? null : () {
                    Navigator.of(dialogContext).pop();
                  },
                  child: Text(
                    l10n.cancel,
                    style: TextStyle(color: Colors.white.withOpacity(0.7)),
                  ),
                ),
                ElevatedButton(
                  onPressed: isVerifying ? null : () async {
                    final otp = otpController.text.trim();
                    if (otp.length != 6) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(l10n.enter6DigitCode),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                      return;
                    }

                    if (!context.mounted) return;
                    setDialogState(() {
                      isVerifying = true;
                    });

                    try {
                      final supabase = Supabase.instance.client;
                      final response = await supabase.auth.verifyOTP(
                        phone: phoneNumber,
                        token: otp,
                        type: OtpType.sms,
                      );

                      if (response.user != null) {
                        // OTP verification başarılı - Bearer token'ı logla
                        final session = supabase.auth.currentSession;
                        if (session != null) {
                          final accessToken = session.accessToken;
                          debugPrint('=== PHONE LOGIN BAŞARILI - BEARER TOKEN ===');
                          debugPrint('Access Token (TAM): $accessToken');
                          debugPrint('Access Token uzunluğu: ${accessToken.length}');
                          debugPrint('Token expires at: ${session.expiresAt}');
                          debugPrint('Token is expired: ${session.isExpired}');
                          debugPrint('User ID: ${session.user.id}');
                          debugPrint('==========================================');
                        }
                        
                        if (context.mounted) {
                          Navigator.of(dialogContext).pop();
                        }
                        if (mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const DashboardScreen(),
                            ),
                          );
                        }
                      }
                    } catch (e) {
                      if (!context.mounted) return;
                      setDialogState(() {
                        isVerifying = false;
                      });
                      
                      String errorMessage = l10n.otpError;
                      if (e.toString().contains('expired')) {
                        errorMessage = l10n.otpExpired;
                      } else if (e.toString().contains('invalid')) {
                        errorMessage = l10n.otpInvalid;
                      }

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(errorMessage),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: isVerifying
                      ? const SizedBox(
                          height: 16,
                          width: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text(l10n.verify),
                ),
              ],
            );
          },
        );
      },
    );
    } finally {
      // Controller'ı temizle
      otpController.dispose();
    }
  }

  Future<void> _loginWithEmail(BuildContext context, String email, String password) async {
    try {
      if (!Supabase.instance.isInitialized) {
        throw Exception('Supabase bağlantısı kurulamadı');
      }

      final supabase = Supabase.instance.client;
      
      // Email ve password'ü temizle
      final cleanEmail = email.toLowerCase().trim();
      final cleanPassword = password.trim();
      
      // Email/password ile giriş denemesi (Supabase Auth otomatik kontrol eder)
      final response = await supabase.auth.signInWithPassword(
        email: cleanEmail,
        password: cleanPassword,
      );
      
      if (response.user != null) {
        // Login başarılı - Bearer token'ı logla
        final session = supabase.auth.currentSession;
        if (session != null) {
          final accessToken = session.accessToken;
          debugPrint('=== LOGIN BAŞARILI - BEARER TOKEN ===');
          debugPrint('Access Token (TAM): $accessToken');
          debugPrint('Access Token uzunluğu: ${accessToken.length}');
          debugPrint('Token expires at: ${session.expiresAt}');
          debugPrint('Token is expired: ${session.isExpired}');
          debugPrint('User ID: ${session.user.id}');
          debugPrint('=====================================');
        }
        
        // Başarılı - Dashboard'a yönlendir
        if (context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const DashboardScreen(),
            ),
          );
        }
      }
    } catch (e) {
      final l10n = AppLocalizations.of(context);
      String errorMessage = l10n?.errorEmailNotRegistered ?? 'Giriş başarısız';
      String errorDetails = '';
      
      final errorString = e.toString().toLowerCase();
      
      if (errorString.contains('Invalid login credentials') || 
          errorString.contains('invalid login') ||
          errorString.contains('invalid_credentials')) {
        errorMessage = l10n?.errorEmailNotRegistered ?? 'E-posta veya şifre hatalı';
        errorDetails = l10n != null ? '' : 'Lütfen e-posta adresinizi ve şifrenizi kontrol edin. Eğer telefon ile kayıt olduysanız, önce telefon numaranız ile giriş yapın.';
      } else if (errorString.contains('Email not confirmed') ||
                 errorString.contains('email_not_confirmed')) {
        errorMessage = l10n?.errorEmailNotRegistered ?? 'E-posta doğrulanmamış';
        errorDetails = l10n != null ? '' : 'Lütfen e-posta adresinize gelen doğrulama linkine tıklayın.';
      } else if (errorString.contains('user not found') ||
                 errorString.contains('user_not_found')) {
        errorMessage = l10n?.errorEmailNotRegistered ?? 'Kullanıcı bulunamadı';
        errorDetails = l10n != null ? '' : 'Bu e-posta ile kayıtlı kullanıcı bulunamadı. Lütfen kayıt olun.';
      } else if (errorString.contains('too many requests') ||
                 errorString.contains('rate_limit')) {
        errorMessage = l10n?.errorEmailNotRegistered ?? 'Çok fazla deneme';
        errorDetails = l10n != null ? '' : 'Lütfen birkaç dakika sonra tekrar deneyin.';
      } else {
        errorDetails = l10n?.errorGeneric(e.toString()) ?? 'Hata: ${e.toString()}';
      }

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  errorMessage,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                if (errorDetails.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    errorDetails,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ],
            ),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 5),
          ),
        );
      }
    }
  }
}

