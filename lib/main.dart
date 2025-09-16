import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  runApp(const JumpSteppApp());
}

class JumpSteppApp extends StatelessWidget {
  const JumpSteppApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JumpStepp',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
      routes: {
        '/home': (context) => const HomePage(),
        '/webview': (context) => const WebViewPage(),
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'JumpStepp',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final links = {
      "Home": "https://jumpstepp.com/en/",
      "Services": "https://jumpstepp.com/en/services",
      "About": "https://jumpstepp.com/en/about",
      "Contact": "https://jumpstepp.com/en/contact",
    };

    return Scaffold(
      appBar: AppBar(title: const Text("JumpStepp")),
      body: ListView(
        children: links.entries.map((entry) {
          return ListTile(
            title: Text(entry.key),
            onTap: () {
              Navigator.pushNamed(context, '/webview',
                  arguments: entry.value);
            },
          );
        }).toList(),
      ),
    );
  }
}

class WebViewPage extends StatelessWidget {
  const WebViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final url = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(title: const Text("JumpStepp")),
      body: WebView(
        initialUrl: url,
        javascriptMode: JavascriptMode.unrestricted,
      ),
    );
  }
}
