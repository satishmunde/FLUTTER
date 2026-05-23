import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppLanguage {
  english(Locale('en', 'US'), 'English'),
  spanish(Locale('es', 'ES'), 'Español'),
  hindi(Locale('hi', 'IN'), 'हिन्दी');

  final Locale locale;
  final String displayName;
  const AppLanguage(this.locale, this.displayName);
}

final localeProvider = StateNotifierProvider<LocaleNotifier, AppLanguage>((ref) {
  return LocaleNotifier();
});

class LocaleNotifier extends StateNotifier<AppLanguage> {
  LocaleNotifier() : super(AppLanguage.english);

  void setLanguage(AppLanguage language) {
    state = language;
  }
}

class AppLocalizations {
  final AppLanguage language;
  AppLocalizations(this.language);

  static final Map<AppLanguage, Map<String, String>> _localizedValues = {
    AppLanguage.english: {
      'app_title': 'Antigravity ERP',
      'welcome_title': 'Welcome to Antigravity',
      'welcome_subtitle': 'The ultimate modular cloud platform for enterprise management.',
      'slide1_title': 'Realtime Analytics',
      'slide1_desc': 'Track your operations, transactions, and server stats reactively.',
      'slide2_title': 'Clean Modular Architecture',
      'slide2_desc': 'Enforcing SOLID principles and clean repository patterns.',
      'login_with_password': 'Sign In with Password',
      'login_with_otp': 'Sign In with OTP',
      'email': 'Email Address',
      'password': 'Password',
      'mobile_number': 'Mobile Number',
      'otp_code': '6-Digit OTP Code',
      'request_otp': 'Request Verification OTP',
      'verify_otp': 'Verify & Sign In',
      'enter_mobile': 'Enter your registered phone number',
      'enter_details': 'Enter your credentials to access the portal',
      'login_button': 'Secure Sign In',
      'login_loading': 'Authenticating details...',
      'logout': 'Log Out Session',
      'settings_title': 'System Settings',
      'appearance': 'Appearance',
      'light_theme': 'Light Theme',
      'dark_theme': 'Dark Theme',
      'system_theme': 'Follow System Settings',
      'tech_stack': 'Platform Tech Stack (2026)',
      'total_sales': 'Total Sales',
      'active_leads': 'Active Leads',
      'pending_tasks': 'Pending Tasks',
      'success_rate': 'Success Rate',
      'recent_txns': 'Recent Transactions',
      'search_client': 'Search client...',
      'performance_summary': 'Performance Summary',
    },
    AppLanguage.spanish: {
      'app_title': 'Antigravity ERP',
      'welcome_title': 'Bienvenido a Antigravity',
      'welcome_subtitle': 'La plataforma modular en la nube definitiva para la gestión empresarial.',
      'slide1_title': 'Analítica en Tiempo Real',
      'slide1_desc': 'Monitoree sus operaciones, transacciones y estadísticas de servidor.',
      'slide2_title': 'Arquitectura Modular Limpia',
      'slide2_desc': 'Haciendo cumplir los principios SOLID y patrones de repositorio limpios.',
      'login_with_password': 'Iniciar Sesión con Contraseña',
      'login_with_otp': 'Iniciar Sesión con OTP',
      'email': 'Correo Electrónico',
      'password': 'Contraseña',
      'mobile_number': 'Número de Teléfono',
      'otp_code': 'Código OTP de 6 dígitos',
      'request_otp': 'Solicitar OTP de Verificación',
      'verify_otp': 'Verificar e Iniciar Sesión',
      'enter_mobile': 'Ingrese su número de teléfono registrado',
      'enter_details': 'Ingrese sus credenciales para acceder al portal',
      'login_button': 'Iniciar Sesión Seguro',
      'login_loading': 'Autenticando detalles...',
      'logout': 'Cerrar Sesión de Usuario',
      'settings_title': 'Ajustes del Sistema',
      'appearance': 'Apariencia',
      'light_theme': 'Tema Claro',
      'dark_theme': 'Tema Oscuro',
      'system_theme': 'Seguir Tema del Sistema',
      'tech_stack': 'Pila Tecnológica (2026)',
      'total_sales': 'Ventas Totales',
      'active_leads': 'Clientes Activos',
      'pending_tasks': 'Tareas Pendientes',
      'success_rate': 'Tasa de Éxito',
      'recent_txns': 'Transacciones Recientes',
      'search_client': 'Buscar cliente...',
      'performance_summary': 'Resumen de Rendimiento',
    },
    AppLanguage.hindi: {
      'app_title': 'एंटीग्रेविटी ERP',
      'welcome_title': 'एंटीग्रेविटी में आपका स्वागत है',
      'welcome_subtitle': 'उद्यम प्रबंधन के लिए अंतिम मॉड्यूलर क्लाउड प्लेटफॉर्म।',
      'slide1_title': 'वास्तविक समय विश्लेषिकी',
      'slide1_desc': 'अपने संचालन, लेनदेन और सर्वर आंकड़ों को तुरंत ट्रैक करें।',
      'slide2_title': 'स्वच्छ मॉड्यूलर आर्किटेक्चर',
      'slide2_desc': 'SOLID सिद्धांतों और स्वच्छ रिपॉजिटरी पैटर्न को लागू करना।',
      'login_with_password': 'पासवर्ड के साथ साइन इन करें',
      'login_with_otp': 'OTP के साथ साइन इन करें',
      'email': 'ईमेल पता',
      'password': 'पासवर्ड',
      'mobile_number': 'मोबाइल नंबर',
      'otp_code': '6-अंकीय OTP कोड',
      'request_otp': 'सत्यापन OTP का अनुरोध करें',
      'verify_otp': 'सत्यापित करें और साइन इन करें',
      'enter_mobile': 'अपना पंजीकृत फोन नंबर दर्ज करें',
      'enter_details': 'पोर्टल तक पहुंचने के लिए अपने क्रेडेंशियल दर्ज करें',
      'login_button': 'सुरक्षित साइन इन',
      'login_loading': 'प्रमाणीकरण हो रहा है...',
      'logout': 'लॉग आउट सत्र',
      'settings_title': 'सिस्टम सेटिंग्स',
      'appearance': 'दिखावट',
      'light_theme': 'लाइट थीम',
      'dark_theme': 'डार्क थीम',
      'system_theme': 'सिस्टम सेटिंग्स का पालन करें',
      'tech_stack': 'प्लेटफार्म टेक स्टैक (2026)',
      'total_sales': 'कुल बिक्री',
      'active_leads': 'सक्रिय लीड्स',
      'pending_tasks': 'लंबित कार्य',
      'success_rate': 'सफलता दर',
      'recent_txns': 'हाल के लेनदेन',
      'search_client': 'ग्राहक खोजें...',
      'performance_summary': 'प्रदर्शन सारांश',
    },
  };

  String translate(String key) {
    return _localizedValues[language]?[key] ?? key;
  }
}

extension LocalizationExtensions on BuildContext {
  String tr(String key) {
    final container = ProviderScope.containerOf(this, listen: false);
    final activeLanguage = container.read(localeProvider);
    return AppLocalizations(activeLanguage).translate(key);
  }
  
  AppLanguage get currentLanguage {
    final container = ProviderScope.containerOf(this, listen: false);
    return container.read(localeProvider);
  }
}
