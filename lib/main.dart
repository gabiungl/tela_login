import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'tela_splash.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const AplicativoSenai(),
    ),
  );
}

class AplicativoSenai extends StatelessWidget {
  const AplicativoSenai({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App SENAI',
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const TelaSplash(),
    );
  }
}
