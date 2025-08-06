import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/Utills/Constant/Colors.dart';
import 'package:state_management/Utills/Routes/Routes.dart';
import 'package:state_management/Utills/Routes/Routes_Names.dart';
import 'package:state_management/ViewModel/Brightness_VM.dart';
import 'package:state_management/ViewModel/Count_VM.dart';
import 'package:state_management/ViewModel/DarkLight_VM.dart';

import 'View/Splash_Screen/Splash_Screen_View.dart' show SplashScreen;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_)=> CountProvider()),
        ChangeNotifierProvider(create: (_) => BrightnessProvider()),
        ChangeNotifierProvider(create: (_) => ThemeChangerProvider()),
      ],
      child: Builder(builder: (BuildContext context){
        final themechangerProvider = Provider.of<ThemeChangerProvider>(context,);
        return MaterialApp(
          title: 'State Management',
          themeMode: themechangerProvider.themeMode,
          theme: ThemeData(
            brightness: Brightness.light,
              iconTheme: IconThemeData(
                color: Colors.teal,
              )
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            iconTheme: IconThemeData(
              color: Colors.red,
            )
          ),
          debugShowCheckedModeBanner: false,
          initialRoute: RoutesNames.SplashScreen,
          onGenerateRoute: AppRoutes.generateRoute,
        );
      })
    );
  }
}

