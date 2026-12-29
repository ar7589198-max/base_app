import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String _device = 'Loading...';
  String _androidId = 'Loading...';
  static const _gold = Color(0xFFFFC107);
  static const _purple = Color(0xFF6C3FC5);

  @override
  void initState() {
    super.initState();
    _loadInfo();
  }

  Future<void> _loadInfo() async {
    final info = DeviceInfoPlugin();
    final android = await info.androidInfo;
    setState(() {
      _device = '${android.manufacturer} ${android.model}';
      _androidId = android.id;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 16),
              _profileCard(),
              const SizedBox(height: 16),
              _infoCard(),
              const SizedBox(height: 16),
              _statsRow(),
              const SizedBox(height: 16),
              _footerCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _purple.withOpacity(0.3),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.bolt, color: _gold),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('HIGH SPY',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                      letterSpacing: 2)),
              Text('PREMIUM EDITION',
                  style: TextStyle(color: Colors.white54, fontSize: 10)),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _gold),
          ),
          child: const Icon(Icons.person, color: _gold, size: 20),
        ),
      ],
    );
  }

  Widget _profileCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [_purple.withOpacity(0.35), Colors.black.withOpacity(0.9)],
        ),
        border: Border.all(color: _gold.withOpacity(0.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('SELAMAT DATANG',
              style: TextStyle(color: Colors.white54, fontSize: 11, letterSpacing: 2)),
          const SizedBox(height: 8),
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundColor: Colors.black,
                child: Icon(Icons.visibility, color: Color(0xFFFF1E3A)),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text('user_highspy',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: _gold),
                ),
                child: const Text('OWNER',
                    style: TextStyle(color: _gold, fontSize: 10)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white.withOpacity(0.04),
        border: Border.all(color: _gold.withOpacity(0.6)),
      ),
      child: Column(
        children: [
          _infoRow(Icons.phone_android, 'Perangkat', _device),
          const Divider(color: Colors.white12),
          _infoRow(Icons.fingerprint, 'Device ID', _androidId),
          const Divider(color: Colors.white12),
          _infoRow(Icons.wifi, 'Network', 'Connected'),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: _gold, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(color: Colors.white54, fontSize: 10)),
              const SizedBox(height: 2),
              Text(value,
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _statsRow() {
    return Row(
      children: [
        Expanded(child: _statCard('2', 'Aktif', Icons.people)),
        const SizedBox(width: 10),
        Expanded(child: _statCard('1', 'Sesi', Icons.link)),
        const SizedBox(width: 10),
        Expanded(child: _statCard('2026', 'Expired', Icons.calendar_today)),
      ],
    );
  }

  Widget _statCard(String value, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white.withOpacity(0.04),
        border: Border.all(color: _gold.withOpacity(0.4)),
      ),
      child: Column(
        children: [
          Icon(icon, color: _gold, size: 18),
          const SizedBox(height: 6),
          Text(value,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
          Text(label,
              style: const TextStyle(color: Colors.white54, fontSize: 10)),
        ],
      ),
    );
  }

  Widget _footerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
            colors: [_purple.withOpacity(0.6), Colors.black]),
        border: Border.all(color: _gold.withOpacity(0.4)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('HIGH SPY',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16)),
          SizedBox(height: 4),
          Text('HACK • CONTROL • DOMINATE',
              style: TextStyle(
                  color: Colors.white54, fontSize: 11, letterSpacing: 2)),
        ],
      ),
    );
  }
}
