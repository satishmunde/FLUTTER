import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:template/core/extensions/context_extensions.dart';
import 'package:template/core/localization/app_localizations.dart';

class WelcomePage extends ConsumerStatefulWidget {
  const WelcomePage({super.key});

  @override
  ConsumerState<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends ConsumerState<WelcomePage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    // Dynamic localization strings using our BuildContext extension!
    final welcomeTitle = context.tr('welcome_title');
    final welcomeSubtitle = context.tr('welcome_subtitle');

    final slides = [
      {
        'title': context.tr('slide1_title'),
        'desc': context.tr('slide1_desc'),
        'icon': Icons.insights_rounded,
      },
      {
        'title': context.tr('slide2_title'),
        'desc': context.tr('slide2_desc'),
        'icon': Icons.schema_outlined,
      },
    ];

    return Scaffold(
      backgroundColor: context.colors.surface,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          // Dynamic Language Selection Switcher
          Container(
            margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: context.colors.onSurface.withOpacity(0.12)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<AppLanguage>(
                value: context.currentLanguage,
                icon: Icon(Icons.language_rounded, size: 18, color: context.colors.primary),
                style: TextStyle(color: context.colors.onSurface, fontWeight: FontWeight.bold, fontSize: 13),
                onChanged: (AppLanguage? newLang) {
                  if (newLang != null) {
                    ref.read(localeProvider.notifier).setLanguage(newLang);
                    setState(() {});
                  }
                },
                items: AppLanguage.values.map((AppLanguage lang) {
                  return DropdownMenuItem<AppLanguage>(
                    value: lang,
                    child: Text(' ${lang.displayName}'),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: context.paddingAllMedium,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              context.heightBoxMedium,
              // Welcome Header
              Text(
                welcomeTitle,
                textAlign: TextAlign.center,
                style: context.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: context.colors.primary,
                ),
              ).animate().fade(duration: 500.ms),
              context.heightBoxSmall,
              Text(
                welcomeSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: context.colors.onSurface.withOpacity(0.6),
                ),
              ).animate().fade(delay: 150.ms, duration: 500.ms),
              
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Swipeable Slides Showcase Section
                    SizedBox(
                      height: 240,
                      child: PageView.builder(
                        controller: _pageController,
                        onPageChanged: (index) {
                          setState(() => _currentPage = index);
                        },
                        itemCount: slides.length,
                        itemBuilder: (context, index) {
                          final slide = slides[index];
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 45,
                                backgroundColor: context.colors.primary.withOpacity(0.08),
                                child: Icon(
                                  slide['icon'] as IconData,
                                  size: 45,
                                  color: context.colors.primary,
                                ),
                              ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
                              context.heightBoxMedium,
                              Text(
                                slide['title'] as String,
                                style: context.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              context.heightBoxSmall,
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                                child: Text(
                                  slide['desc'] as String,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(color: context.colors.onSurface.withOpacity(0.5)),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    
                    // Slide Indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        slides.length,
                        (index) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4.0),
                          width: _currentPage == index ? 24.0 : 8.0,
                          height: 8.0,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4.0),
                            color: _currentPage == index
                                ? context.colors.primary
                                : context.colors.onSurface.withOpacity(0.2),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Sign In Actions Section
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Button 1: Sign in with Password
                  ElevatedButton(
                    onPressed: () {
                      context.push('/login-password');
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      backgroundColor: context.colors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                    ),
                    child: Text(
                      context.tr('login_with_password'),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ).animate().slideY(begin: 0.1, end: 0, duration: 400.ms),
                  
                  context.heightBoxMedium,
                  
                  // Button 2: Sign in with OTP
                  OutlinedButton(
                    onPressed: () {
                      context.push('/login-otp');
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      side: BorderSide(color: context.colors.primary.withOpacity(0.5)),
                      foregroundColor: context.colors.primary,
                    ),
                    child: Text(
                      context.tr('login_with_otp'),
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ).animate().slideY(begin: 0.2, end: 0, duration: 400.ms),
                ],
              ),
              context.heightBoxMedium,
            ],
          ),
        ),
      ),
    );
  }
}
