import 'package:flutter/material.dart';
import 'package:state_management/Resources/Widgets/Coustem_Conatiner.dart';
import 'package:state_management/Utills/Routes/Routes_Names.dart';
import '../../Utills/Constant/Colors.dart';

class HomeScreenView extends StatefulWidget {
  const HomeScreenView({super.key});

  @override
  State<HomeScreenView> createState() => _HomeScreenViewState();
}

class _HomeScreenViewState extends State<HomeScreenView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kbluecolor,
        title: Text(
          'Home Screen',
          style: TextStyle(
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CoustemConatiner(
                title: 'Counter',
              onpress: (){
                  Navigator.pushNamed(context, RoutesNames.counterscreen);
              },
            ),
            SizedBox(
              height: 20,
            ),
            CoustemConatiner(
                title: 'Brightness',
              onpress: (){
                Navigator.pushNamedAndRemoveUntil(context, RoutesNames.brightnesscreen, (router) => true);
              },
            ),
            SizedBox(
              height: 20,
            ),
            CoustemConatiner(
                title: 'DarkLight',
              onpress: (){
                Navigator.pushNamedAndRemoveUntil(context, RoutesNames.darklightscreen, (router) => true);
              },
            ),
          ],
        ),
      ),
    );
  }
}
