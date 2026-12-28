import 'dart:async';
import 'package:flutter/material.dart';
import 'login_page.dart';

class BiometricPage extends StatefulWidget {
  const BiometricPage({super.key});

  @override
  State<BiometricPage> createState() => _BiometricPageState();
}

class _BiometricPageState extends State<BiometricPage> {
  static const _cyan = Color(0xFF00E5FF);

  double _progress = 0.0;
  Timer? _timer;
  bool _holding = false;
  bool _done = false;

  void _startHold() {
    if (_done) return;
    _holding = true;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 30), (t) {
      if (!_holding) {
        t.cancel();
        return;
      }
      setState(() {
        _progress += 0.01;
        if (_progress >= 1.0) {
          _progress = 1.0;
          t.cancel();
          _done = true;
          _onSuccess();
        }
      });
    });
  }

  void _stopHold() {
    _holding = false;
    _timer?.cancel();
    if (_progress < 1.0 && !_done) {
      _timer = Timer.periodic(const Duration(milliseconds: 20), (t) {
        setState(() {
          _progress -= 0.02;
          if (_progress <= 0) {
            _progress = 0;
            t.cancel();
          }
        });
      });
    }
  }

  void _onSuccess() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final percent = (_progress * 100).round();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.1),
            radius: 1.4,
            colors: [
              Color(0xFF122024),
              Color(0xFF050809),
              Color(0xFF000000),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 24),
              const Text(
                'HIGH SPY',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 6,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _cyan.withOpacity(0.7)),
                  color: _cyan.withOpacity(0.08),
                ),
                child: const Text(
                  'BIOMETRIC ACCESS',
                  style: TextStyle(
                    color: _cyan,
                    fontSize: 12,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTapDown: (_) => _startHold(),
                onTapUp: (_) => _stopHold(),
                onTapCancel: _stopHold,
                child: SizedBox(
                  width: 220,
                  height: 220,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 220,
                        height: 220,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black.withOpacity(0.4),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.15),
                            width: 2,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 170,
                        height: 170,
                        child: CircularProgressIndicator(
                          value: _progress,
                          strokeWidth: 4,
                          backgroundColor: Colors.white12,
                          valueColor:
                              const AlwaysStoppedAnimation<Color>(_cyan),
                        ),
                      ),
                      Icon(
                        Icons.fingerprint,
                        size: 96,
                        color: _progress > 0 ? _cyan : Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Text(
                '[ $percent% ]',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: _progress > 0 ? _cyan : Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white24),
                ),
                child: Text(
                  _holding || _progress > 0
                      ? 'MEMVERIFIKASI...'
                      : 'TAHAN SIDIK JARI UNTUK MASUK',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Text(
                  'ENCRYPTED PROTOCOL  •  256-BIT SHA',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 10,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
