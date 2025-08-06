import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Utills/Constant/Colors.dart' show kbluecolor;
import '../../ViewModel/DarkLight_VM.dart';

class DarklightExaView extends StatefulWidget {
  const DarklightExaView({super.key});

  @override
  State<DarklightExaView> createState() => _DarklightExaViewState();
}

class _DarklightExaViewState extends State<DarklightExaView> {
  @override
  Widget build(BuildContext context) {
    final themechangerProvider = Provider.of<ThemeChangerProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kbluecolor,
        title: Text(
          'Dark Light Screen',
          style: TextStyle(
              fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            RadioListTile<ThemeMode>(
              title: Text(
                'Light Mode',
              ),
                value: ThemeMode.light,
                groupValue: themechangerProvider.themeMode,
                onChanged: themechangerProvider.setTheme,
            ),
            RadioListTile<ThemeMode>(
              title: Text(
                'Dark Mode',
              ),
              value: ThemeMode.dark,
              groupValue: themechangerProvider.themeMode,
              onChanged: themechangerProvider.setTheme,
            ),
            RadioListTile<ThemeMode>(
              title: Text(
                'System Mode',
              ),
              value: ThemeMode.system,
              groupValue: themechangerProvider.themeMode,
              onChanged: themechangerProvider.setTheme,
            ),
            Icon(
              Icons.favorite,
            ),
          ],
        ),
      ),
    );
  }
}
