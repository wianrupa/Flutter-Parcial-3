import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // <-- Importante
import 'package:imagenes_api/config/theme/app_theme.dart';
import 'package:imagenes_api/presentation/providers/chat_provider.dart'; // <-- Tu proveedor
import 'package:imagenes_api/presentation/screens/chat/chat_screen.dart';

void main() => runApp(const AppState());

class AppState extends StatelessWidget {
  const AppState({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ChatProvider(),
        ), // <-- Aquí nace tu ChatProvider
      ],
      child: const MyApp(),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Imagenes API Chat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme(
        selectedColor: 1,
      ).theme(), // Ajusta según tu configuración de tema
      home: const ChatScreen(),
    );
  }
}
