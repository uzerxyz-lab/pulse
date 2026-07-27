import 'package:flutter/material.dart';

void main() {
  runApp(const PrivatePulseApp());
}

// ==========================================
// 1. THEME MANAGER (4 Themes Support)
// ==========================================
enum AppThemeMode { light, dark, neon, ocean }

class ThemeController extends ChangeNotifier {
  AppThemeMode _currentTheme = AppThemeMode.neon;

  AppThemeMode get currentTheme => _currentTheme;

  ThemeData get themeData {
    switch (_currentTheme) {
      case AppThemeMode.light:
        return ThemeData(
          brightness: Brightness.light,
          primaryColor: Colors.blueAccent,
          scaffoldBackgroundColor: const Color(0xFFF0F4F8),
          cardColor: Colors.white,
          appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: Colors.black),
          colorScheme: const ColorScheme.light(primary: Colors.blueAccent),
        );
      case AppThemeMode.neon:
        return ThemeData(
          brightness: Brightness.dark,
          primaryColor: const Color(0xFF00FFCC),
          scaffoldBackgroundColor: const Color(0xFF0D1117),
          cardColor: const Color(0xFF161B22),
          appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF161B22), foregroundColor: Color(0xFF00FFCC)),
          colorScheme: const ColorScheme.dark(primary: Color(0xFF00FFCC)),
        );
      case AppThemeMode.ocean:
        return ThemeData(
          brightness: Brightness.dark,
          primaryColor: const Color(0xFF00B4D8),
          scaffoldBackgroundColor: const Color(0xFF03035E),
          cardColor: const Color(0xFF0077B6),
          appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF0077B6), foregroundColor: Colors.white),
          colorScheme: const ColorScheme.dark(primary: Color(0xFF00B4D8)),
        );
      case AppThemeMode.dark:
      default:
        return ThemeData(
          brightness: Brightness.dark,
          primaryColor: Colors.deepPurpleAccent,
          scaffoldBackgroundColor: const Color(0xFF121212),
          cardColor: const Color(0xFF1E1E1E),
          appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF1E1E1E), foregroundColor: Colors.white),
          colorScheme: const ColorScheme.dark(primary: Colors.deepPurpleAccent),
        );
    }
  }

  void changeTheme(AppThemeMode theme) {
    _currentTheme = theme;
    notifyListeners();
  }
}

final themeController = ThemeController();

// ==========================================
// 2. MAIN APP
// ==========================================
class PrivatePulseApp extends StatefulWidget {
  const PrivatePulseApp({super.key});

  @override
  State<PrivatePulseApp> createState() => _PrivatePulseAppState();
}

class _PrivatePulseAppState extends State<PrivatePulseApp> {
  @override
  void initState() {
    super.initState();
    themeController.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Private Pulse',
      debugShowCheckedModeBanner: false,
      theme: themeController.themeData,
      home: const PhoneAuthScreen(),
    );
  }
}

// ==========================================
// 3. PHONE AUTH SCREEN (Login / OTP)
// ==========================================
class PhoneAuthScreen extends StatefulWidget {
  const PhoneAuthScreen({super.key});

  @override
  State<PhoneAuthScreen> createState() => _PhoneAuthScreenState();
}

class _PhoneAuthScreenState extends State<PhoneAuthScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  bool _codeSent = false;

  void _sendOTP() {
    if (_phoneController.text.isNotEmpty) {
      setState(() {
        _codeSent = true;
      });
    }
  }

  void _verifyAndLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const ChatScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Private Pulse Auth"),
        elevation: 0,
        actions: [
          PopupMenuButton<AppThemeMode>(
            icon: const Icon(Icons.palette_outlined),
            onSelected: (AppThemeMode mode) => themeController.changeTheme(mode),
            itemBuilder: (context) => [
              const PopupMenuItem(value: AppThemeMode.neon, child: Text("Neon Night")),
              const PopupMenuItem(value: AppThemeMode.ocean, child: Text("Ocean Blue")),
              const PopupMenuItem(value: AppThemeMode.dark, child: Text("Dark Mode")),
              const PopupMenuItem(value: AppThemeMode.light, child: Text("Light Mode")),
            ],
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(Icons.security_rounded, size: 80, color: theme.primaryColor),
            const SizedBox(height: 16),
            Text(
              "Private Pulse",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: theme.primaryColor),
            ),
            const SizedBox(height: 8),
            Text(
              _codeSent ? "درج شدہ نمبر پر آیا ہوا 6 ہندسوں کا OTP درج کریں" : "شروع کرنے کے لیے اپنا موبائل نمبر درج کریں",
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            if (!_codeSent) ...[
              TextField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "موبائل نمبر",
                  hintText: "+92 300 1234567",
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _sendOTP,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("OTP حاصل کریں", style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ] else ...[
              TextField(
                controller: _otpController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 20, letterSpacing: 8),
                decoration: InputDecoration(
                  hintText: "123456",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _verifyAndLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("لاگ ان کریں", style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 4. MAIN CHAT SCREEN (Messages & Calls)
// ==========================================
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Map<String, dynamic>> _messages = [
    {"text": "سلام! پرائیویٹ پلس میں خوش آمدید!", "isMe": false, "time": "10:00 AM", "type": "text"},
    {"text": "وعلیکم السلام! تھیم اور ڈیزائن زبردست لگ رہا ہے!", "isMe": true, "time": "10:01 AM", "type": "text"},
  ];

  final TextEditingController _textController = TextEditingController();

  void _sendMessage({String type = 'text', String textContent = ''}) {
    String messageText = textContent.isNotEmpty ? textContent : _textController.text.trim();
    if (messageText.isEmpty) return;

    setState(() {
      _messages.add({
        "text": messageText,
        "isMe": true,
        "time": "10:02 AM",
        "type": type,
      });
      _textController.clear();
    });
  }

  void _showMediaPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(20),
        height: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("میڈیا شیئر کریں", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildOption(Icons.image, "تصویر", Colors.purple, () {
                  Navigator.pop(ctx);
                  _sendMessage(type: 'image', textContent: "📷 [IMAGE_ATTACHMENT.png]");
                }),
                _buildOption(Icons.videocam, "ویڈیو", Colors.red, () {
                  Navigator.pop(ctx);
                  _sendMessage(type: 'video', textContent: "🎥 [VIDEO_ATTACHMENT.mp4]");
                }),
                _buildOption(Icons.insert_drive_file, "ڈاکومنٹ", Colors.blue, () {
                  Navigator.pop(ctx);
                  _sendMessage(type: 'doc', textContent: "📄 [DOCUMENT.pdf]");
                }),
                _buildOption(Icons.mic, "وائس نوٹ", Colors.orange, () {
                  Navigator.pop(ctx);
                  _sendMessage(type: 'audio', textContent: "🎙️ [VOICE_NOTE.aac]");
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(IconData icon, String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 25,
            backgroundColor: color.withOpacity(0.2),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  void _triggerCall(String callType) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$callType ڈائل ہو رہی ہے...")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("پرائیویٹ ممبر", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text("آن لائن", style: TextStyle(fontSize: 12, color: Colors.greenAccent)),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: () => _triggerCall("وائس کال"),
          ),
          IconButton(
            icon: const Icon(Icons.videocam),
            onPressed: () => _triggerCall("ویڈیو کال"),
          ),
          PopupMenuButton<AppThemeMode>(
            icon: const Icon(Icons.palette_outlined),
            onSelected: (AppThemeMode mode) => themeController.changeTheme(mode),
            itemBuilder: (context) => [
              const PopupMenuItem(value: AppThemeMode.neon, child: Text("Neon Night")),
              const PopupMenuItem(value: AppThemeMode.ocean, child: Text("Ocean Blue")),
              const PopupMenuItem(value: AppThemeMode.dark, child: Text("Dark Mode")),
              const PopupMenuItem(value: AppThemeMode.light, child: Text("Light Mode")),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Chat Feed
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isMe = msg['isMe'];

                return Align(
                  alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: isMe ? theme.primaryColor : theme.cardColor,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12),
                        topRight: const Radius.circular(12),
                        bottomLeft: isMe ? const Radius.circular(12) : Radius.zero,
                        bottomRight: isMe ? Radius.zero : const Radius.circular(12),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                      children: [
                        Text(
                          msg['text'],
                          style: TextStyle(
                            color: isMe ? Colors.black : Colors.white,
                            fontSize: 15,
                            fontWeight: msg['type'] != 'text' ? FontWeight.bold : FontWeight.normal,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          msg['time'],
                          style: TextStyle(fontSize: 10, color: isMe ? Colors.black54 : Colors.grey),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Input Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            color: theme.cardColor,
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.add_circle_outline, color: theme.primaryColor),
                  onPressed: _showMediaPicker,
                ),
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      hintText: "پیغام لکھیں...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: theme.primaryColor),
                  onPressed: () => _sendMessage(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
