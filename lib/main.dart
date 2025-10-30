import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const BreezeLoginApp());

const _accent = Color(0xFF1EBB93);
const _panelRadius = 30.0;

extension _ColorOpacityCompat on Color {
  /// Provides forward-compatible opacity adjustments without relying on
  /// bleeding-edge SDK APIs.
  Color compatOpacity(double opacity) {
    final clamped = opacity.clamp(0.0, 1.0);
    // ignore: deprecated_member_use
    final channels = value & 0x00FFFFFF;
    final r = (channels >> 16) & 0xFF;
    final g = (channels >> 8) & 0xFF;
    final b = channels & 0xFF;
    return Color.fromARGB((clamped * 255).round(), r, g, b);
  }
}

class BreezeLoginApp extends StatelessWidget {
  const BreezeLoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: _accent,
      brightness: Brightness.light,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Glassmorphic Login',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF8FAFD),
        fontFamily: 'SF Pro Text',
      ),
      home: const BreezeLogin(),
    );
  }
}

class BreezeLogin extends StatefulWidget {
  const BreezeLogin({super.key});

  @override
  State<BreezeLogin> createState() => _BreezeLoginState();
}

class _BreezeLoginState extends State<BreezeLogin> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _rememberMe = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    HapticFeedback.lightImpact();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Signed in (demo)')));
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const _CalmBackdrop(),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = (constraints.maxWidth - 32)
                    .clamp(300.0, 420.0)
                    .toDouble();

                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(vertical: 48),
                  physics: const BouncingScrollPhysics(),
                  child: Center(
                    child: _GlassPanel(
                      width: width,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(height: 4),
                          const _LockBadge(),
                          const SizedBox(height: 24),
                          const Text(
                            'Welcome back',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1A1A1A),
                              letterSpacing: -0.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Sign in to continue building.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: const Color(0xFF666666),
                              fontSize: 15,
                              height: 1.4,
                              letterSpacing: 0.1,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 32),
                          _InputField(
                            controller: _emailCtrl,
                            hint: 'Email address',
                            icon: Icons.mail_rounded,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 18),
                          _InputField(
                            controller: _passwordCtrl,
                            hint: 'Password',
                            icon: Icons.lock_rounded,
                            obscure: true,
                            onSubmitted: (_) => _submit(),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              SizedBox(
                                width: 20,
                                height: 20,
                                child: Checkbox(
                                  value: _rememberMe,
                                  onChanged: (value) =>
                                      setState(() => _rememberMe = value ?? false),
                                  activeColor: const Color(0xFF1976D2),
                                  checkColor: Colors.white,
                                  side: BorderSide(
                                    color: const Color(0xFFCCCCCC),
                                    width: 1.5,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Text(
                                'Remember me',
                                style: TextStyle(
                                  color: Color(0xFF333333),
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () =>
                                        ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Reset password (coming soon)'),
                                      ),
                                    ),
                                    style: TextButton.styleFrom(
                                      foregroundColor: const Color(0xFF1976D2),
                                      padding: EdgeInsets.zero,
                                      minimumSize: Size.zero,
                                    ),
                                    child: const Text(
                                      'Forgot password?',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          _AnimatedGlowButton(onPressed: _submit),
                          const SizedBox(height: 26),
                          Row(
                            children: [
                              Expanded(
                                child: Divider(
                                  color: const Color(0xFFCCCCCC),
                                  thickness: 1,
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12),
                                child: Text(
                                  'or continue with',
                                  style: TextStyle(
                                    color: Color(0xFF888888),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(
                                  color: const Color(0xFFCCCCCC),
                                  thickness: 1,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Row(
                            children: [
                              Expanded(
                                child: _SocialButton(
                                  icon: Icons.apple,
                                  label: 'Apple',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _SocialButton(
                                  icon: Icons.g_translate_rounded,
                                  label: 'Google',
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'New here?',
                                style: TextStyle(
                                  color: Color(0xFF666666),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(width: 6),
                              TextButton(
                                onPressed: () => HapticFeedback.selectionClick(),
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  foregroundColor: const Color(0xFF1976D2),
                                ),
                                child: const Text(
                                  'Create account',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/* ------------------------------ components ------------------------------ */

class _AnimatedGlowButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _AnimatedGlowButton({required this.onPressed});

  @override
  State<_AnimatedGlowButton> createState() => _AnimatedGlowButtonState();
}

class _AnimatedGlowButtonState extends State<_AnimatedGlowButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _glowAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.scale(
            scale: _isPressed ? 0.95 : 1.0,
            child: Container(
              height: 54,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(27),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1976D2).compatOpacity(0.4 * _glowAnimation.value),
                    blurRadius: 40 * _glowAnimation.value,
                    spreadRadius: 8 * _glowAnimation.value,
                  ),
                  BoxShadow(
                    color: const Color(0xFF42A5F5).compatOpacity(0.3 * _glowAnimation.value),
                    blurRadius: 50 * _glowAnimation.value,
                    spreadRadius: 12 * _glowAnimation.value,
                  ),
                  BoxShadow(
                    color: const Color(0xFF64B5F6).compatOpacity(0.2 * _glowAnimation.value),
                    blurRadius: 60 * _glowAnimation.value,
                    spreadRadius: 15 * _glowAnimation.value,
                  ),
                ],
              ),
              child: ElevatedButton(
                onPressed: widget.onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  foregroundColor: Colors.white,
                  shadowColor: Colors.transparent,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(27),
                  ),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _GlassPanel extends StatefulWidget {
  final double width;
  final Widget child;

  const _GlassPanel({required this.width, required this.child});

  @override
  State<_GlassPanel> createState() => _GlassPanelState();
}

class _GlassPanelState extends State<_GlassPanel>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(reverse: true);

    _shimmerAnimation = Tween<double>(begin: 0.08, end: 0.12).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return SizedBox(
          width: widget.width,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(_panelRadius),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 35, sigmaY: 35),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.compatOpacity(0.85 + (_shimmerAnimation.value * 0.5)),
                      Colors.white.compatOpacity(0.75),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(_panelRadius),
                  border: Border.all(
                    color: Colors.white.compatOpacity(0.8),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.compatOpacity(0.08),
                      blurRadius: 50,
                      offset: const Offset(0, 25),
                      spreadRadius: -10,
                    ),
                    BoxShadow(
                      color: const Color(0xFFE0E0E0).compatOpacity(0.6),
                      blurRadius: 50,
                      spreadRadius: 5,
                    ),
                    BoxShadow(
                      color: const Color(0xFFD0D0D0).compatOpacity(0.4),
                      blurRadius: 60,
                      spreadRadius: 8,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(32, 40, 32, 30),
                  child: widget.child,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _LockBadge extends StatefulWidget {
  const _LockBadge();

  @override
  State<_LockBadge> createState() => _LockBadgeState();
}

class _LockBadgeState extends State<_LockBadge>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.15).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
            color: const Color(0xFF1976D2),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1976D2).compatOpacity(0.5 * _pulseAnimation.value),
                blurRadius: 50 * _pulseAnimation.value,
                spreadRadius: 10 * _pulseAnimation.value,
              ),
              BoxShadow(
                color: const Color(0xFF42A5F5).compatOpacity(0.4 * _pulseAnimation.value),
                blurRadius: 60 * _pulseAnimation.value,
                spreadRadius: 15 * _pulseAnimation.value,
              ),
              BoxShadow(
                color: const Color(0xFF64B5F6).compatOpacity(0.3 * _pulseAnimation.value),
                blurRadius: 70 * _pulseAnimation.value,
                spreadRadius: 20 * _pulseAnimation.value,
              ),
              BoxShadow(
                color: Colors.black.compatOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.lock_outline_rounded,
            size: 32,
            color: Colors.white,
          ),
        );
      },
    );
  }
}

class _InputField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final TextInputType? keyboardType;
  final ValueChanged<String>? onSubmitted;

  const _InputField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.keyboardType,
    this.onSubmitted,
  });

  @override
  State<_InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<_InputField> {
  late bool _obscured = widget.obscure;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.compatOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE0E0E0),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFE0E0E0).compatOpacity(0.5),
            blurRadius: 25,
            spreadRadius: 2,
          ),
          BoxShadow(
            color: const Color(0xFFD0D0D0).compatOpacity(0.3),
            blurRadius: 30,
            spreadRadius: 3,
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      child: Row(
        children: [
          Icon(widget.icon, color: const Color(0xFF1976D2), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: widget.controller,
              obscureText: _obscured,
              keyboardType: widget.keyboardType,
              textInputAction:
                  widget.obscure ? TextInputAction.done : TextInputAction.next,
              onSubmitted: widget.onSubmitted,
              cursorColor: const Color(0xFF1976D2),
              decoration: InputDecoration(
                hintText: widget.hint,
                border: InputBorder.none,
                hintStyle: const TextStyle(
                  color: Color(0xFFAAAAAA),
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                ),
              ),
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          if (widget.obscure)
            IconButton(
              onPressed: () => setState(() => _obscured = !_obscured),
              icon: Icon(
                _obscured ? Icons.visibility_off : Icons.visibility,
                color: const Color(0xFF1976D2),
                size: 19,
              ),
              splashRadius: 18,
            ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatefulWidget {
  final IconData icon;
  final String label;

  const _SocialButton({required this.icon, required this.label});

  @override
  State<_SocialButton> createState() => _SocialButtonState();
}

class _SocialButtonState extends State<_SocialButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        HapticFeedback.selectionClick();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: Transform.scale(
        scale: _isPressed ? 0.95 : 1.0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: Colors.white.compatOpacity(0.4),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _isPressed
                  ? const Color(0xFFCCCCCC)
                  : const Color(0xFFE0E0E0),
              width: 1,
            ),
            boxShadow: _isPressed
                ? [
                    BoxShadow(
                      color: const Color(0xFFD0D0D0).compatOpacity(0.6),
                      blurRadius: 30,
                      spreadRadius: 3,
                    ),
                    BoxShadow(
                      color: const Color(0xFF1976D2).compatOpacity(0.2),
                      blurRadius: 35,
                      spreadRadius: 5,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: const Color(0xFFE0E0E0).compatOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 1,
                    ),
                    BoxShadow(
                      color: const Color(0xFFD0D0D0).compatOpacity(0.3),
                      blurRadius: 25,
                      spreadRadius: 2,
                    ),
                  ],
          ),
          child: OutlinedButton(
            onPressed: () => HapticFeedback.selectionClick(),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF1A1A1A),
              backgroundColor: Colors.transparent,
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(widget.icon, size: 18, color: const Color(0xFF1976D2)),
                const SizedBox(width: 8),
                Text(
                  widget.label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* ----------------------------- background ----------------------------- */

class _CalmBackdrop extends StatelessWidget {
  const _CalmBackdrop();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFAFAFA),
                Color(0xFFF5F5F5),
                Color(0xFFEEEEEE),
                Color(0xFFE8E8E8),
              ],
              stops: [0.0, 0.3, 0.7, 1.0],
            ),
          ),
        ),
        Positioned(
          left: -150,
          top: -150,
          child: _GlowCircle(
            size: 550,
            color: const Color(0xFFFFFFFF).compatOpacity(0.6),
          ),
        ),
        Positioned(
          right: -130,
          bottom: -130,
          child: _GlowCircle(
            size: 520,
            color: const Color(0xFFF0F0F0).compatOpacity(0.5),
          ),
        ),
        Positioned(
          right: 20,
          top: 60,
          child: _GlowCircle(
            size: 480,
            color: const Color(0xFFE0E0E0).compatOpacity(0.55),
          ),
        ),
        Positioned(
          left: 30,
          bottom: 130,
          child: _GlowCircle(
            size: 420,
            color: const Color(0xFFDDDDDD).compatOpacity(0.5),
          ),
        ),
        Positioned(
          left: 120,
          top: 220,
          child: _GlowCircle(
            size: 380,
            color: const Color(0xFFE5E5E5).compatOpacity(0.45),
          ),
        ),
        Positioned(
          right: 100,
          bottom: 250,
          child: _GlowCircle(
            size: 340,
            color: const Color(0xFFD8D8D8).compatOpacity(0.5),
          ),
        ),
        Positioned(
          left: 200,
          bottom: 100,
          child: _GlowCircle(
            size: 300,
            color: const Color(0xFFEEEEEE).compatOpacity(0.4),
          ),
        ),
      ],
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final double size;
  final Color color;

  const _GlowCircle({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color,
            color.compatOpacity(0.0),
          ],
        ),
      ),
    );
  }
}
