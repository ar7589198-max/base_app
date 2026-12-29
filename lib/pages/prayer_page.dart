import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PrayerPage extends StatefulWidget {
  const PrayerPage({super.key});

  @override
  State<PrayerPage> createState() => _PrayerPageState();
}

class _PrayerPageState extends State<PrayerPage> {
  bool _loading = true;
  String _error = '';
  Map<String, dynamic> _times = {};
  String _city = 'Jakarta';

  static const _gold = Color(0xFFFFC107);
  static const _purple = Color(0xFF6C3FC5);

  @override
  void initState() {
    super.initState();
    _loadPrayerTimes();
  }

  Future<void> _loadPrayerTimes() async {
    setState(() {
      _loading = true;
      _error = '';
    });

    try {
      final cityId = '1301';
      final now = DateTime.now();
      final date =
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

      final res = await http.get(Uri.parse(
          'https://api.myquran.com/v2/sholat/jadwal/$cityId/$date'));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        setState(() {
          _times = data['data']?['jadwal'] ?? {};
          _city = data['data']?['lokasi'] ?? 'Jakarta';
          _loading = false;
        });
      } else {
        setState(() {
          _error = 'Gagal memuat data (${res.statusCode})';
          _loading = false;
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error: $e';
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        title: const Text('Jadwal Shalat'),
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: _gold),
            onPressed: _loadPrayerTimes,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator(color: _gold))
          : _error.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_error,
                          style: const TextStyle(color: Colors.redAccent)),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: _loadPrayerTimes,
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              _purple.withOpacity(0.5),
                              Colors.black,
                            ],
                          ),
                          border: Border.all(color: _gold.withOpacity(0.5)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.location_on,
                                color: _gold, size: 28),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Lokasi',
                                      style: TextStyle(
                                          color: Colors.white54,
                                          fontSize: 11)),
                                  Text(_city,
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      ..._timeCards(),
                    ],
                  ),
                ),
    );
  }

  List<Widget> _timeCards() {
    final entries = [
      ('Imsak', _times['imsak']),
      ('Subuh', _times['subuh']),
      ('Terbit', _times['terbit']),
      ('Dzuhur', _times['dzuhur']),
      ('Ashar', _times['ashar']),
      ('Maghrib', _times['maghrib']),
      ('Isya', _times['isya']),
    ];

    return entries.map((e) {
      final label = e.$1;
      final time = e.$2 ?? '--:--';
      return Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: Colors.white.withOpacity(0.04),
          border: Border.all(color: _gold.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            const Icon(Icons.access_time, color: _gold, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: const TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w600)),
            ),
            Text(time,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
          ],
        ),
      );
    }).toList();
  }
}
