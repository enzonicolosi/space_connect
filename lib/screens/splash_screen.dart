import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade, _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1400));
    _fade  = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeIn));
    _scale = Tween<double>(begin: 0.7, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutBack));
    _ctrl.forward();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: ScaleTransition(
            scale: _scale,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 100, height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFF6B35).withOpacity(0.15),
                    border: Border.all(color: const Color(0xFFFF6B35).withOpacity(0.5), width: 2),
                  ),
                  child: const Icon(Icons.satellite_alt_rounded, color: Color(0xFFFF6B35), size: 52),
                ),
                const SizedBox(height: 24),
                const Text('SPACE CONNECT', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 4)),
                const SizedBox(height: 8),
                Text('Monitoramento de Debris Espaciais', style: TextStyle(fontSize: 13, color: Colors.white.withOpacity(0.5))),
                const SizedBox(height: 48),
                SizedBox(width: 140, child: LinearProgressIndicator(backgroundColor: Colors.white10, color: const Color(0xFFFF6B35), borderRadius: BorderRadius.circular(4))),
                const SizedBox(height: 48),
                Text('Global Solution FIAP 2026', style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.3))),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
