import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final Random _random = Random();

  final List<String> quoteTopics = [
    'motivational quotes',
    'love quotes',
    'life quotes',
    'success quotes',
    'self discipline quotes',
    'deep quotes',
    'healing quotes',
    'confidence quotes',
    'positive mindset quotes',
  ];

  String qrData = '';

  @override
  void initState() {
    super.initState();
    generateNewQr();
  }

  void generateNewQr() {
    final topic = quoteTopics[_random.nextInt(quoteTopics.length)];
    final encodedTopic = Uri.encodeComponent(topic);

    setState(() {
      qrData =
          'https://www.pinterest.com/search/pins/?q=$encodedTopic';
    });
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            QrImageView(
              data: qrData,
              version: QrVersions.auto,
              size: 220,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: generateNewQr,
              child: const Text('Generate Quote QR'),
            ),
          ],
        ),
      ),
    );
  }
}
