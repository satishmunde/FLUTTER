import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:template/core/extensions/context_extensions.dart';
import 'package:template/features/auth/presentation/controllers/auth_controller.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  @override
  void initState() {
    super.initState();
    _startSessionCheck();
  }

  void _startSessionCheck() async {
    // Elegant delay to showcase splash logotype and animations
    await Future.delayed(const Duration(milliseconds: 2400));
    
    if (!mounted) return;

    final authState = ref.read(authControllerProvider);
    
    if (authState is AuthAuthenticated) {
      context.go('/dashboard');
    } else {
      context.go('/welcome');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.surface,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Container with high aesthetic custom decorations
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [context.colors.primary, context.colors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: context.colors.primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.dashboard_customize_rounded,
                size: 50,
                color: Colors.white,
              ),
            )
            .animate()
            .scale(delay: 200.ms, duration: 800.ms, curve: Curves.elasticOut)
            .fadeIn(duration: 400.ms)
            .then(delay: 500.ms)
            .shimmer(duration: 1000.ms),
            
            context.heightBoxLarge,
            
            // App branding name
            Text(
              'ANTIGRAVITY',
              style: context.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w900,
                letterSpacing: 8.0,
                color: context.colors.onSurface,
              ),
            )
            .animate()
            .fade(delay: 400.ms, duration: 600.ms)
            .slideY(begin: 0.2, end: 0, curve: Curves.easeOutCubic),
            
            context.heightBoxSmall,
            
            // App tagline
            Text(
              'Next-Gen Enterprise Platform',
              style: TextStyle(
                color: context.colors.onSurface.withOpacity(0.5),
                letterSpacing: 1.5,
                fontSize: 12,
              ),
            )
            .animate()
            .fade(delay: 600.ms, duration: 600.ms),
            
            const SizedBox(height: 60),
            
            // Micro progress spinner
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(context.colors.primary),
              ),
            )
            .animate()
            .fade(delay: 800.ms, duration: 400.ms),
          ],
        ),
      ),
    );
  }
}
