import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

void main() async {
  // Flutter elementlerinin hazır olduğundan emin oluyoruz
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter iOS Bildirim',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BildirimEkrani(),
    );
  }
}

class BildirimEkrani extends StatefulWidget {
  const BildirimEkrani({super.key});

  @override
  State<BildirimEkrani> createState() => _BildirimEkraniState();
}

class _BildirimEkraniState extends State<BildirimEkrani> {
  // Bildirim motorunu tanımlıyoruz
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    _bildirimAyarlariniYap();
  }

  // iOS ve Android için ilk ayarlar
  Future<void> _bildirimAyarlariniYap() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  // Butona basınca çalışacak olan fonksiyon
  Future<void> _bildirimGonder() async {
    const DarwinNotificationDetails iosDetaylar = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails platformDetaylar = NotificationDetails(
      iOS: iosDetaylar,
      android: AndroidNotificationDetails('kanal_id', 'Genel Bildirimler'),
    );

    await flutterLocalNotificationsPlugin.show(
      1, // Bildirim ID
      'Başardın! 🚀', // Başlık
      'CodeMagic build almaya hazır, bu bir test bildirimidir.', // Mesaj
      platformDetaylar,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CodeMagic Test App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.notifications_active, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _bildirimGonder,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
              child: const Text('Bildirim Gönder', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}