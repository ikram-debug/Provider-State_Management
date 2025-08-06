import 'package:flutter/material.dart';

import '../../Utills/Constant/Colors.dart';

class CoustemConatiner extends StatelessWidget {

  final String title;
  final VoidCallback onpress;

  const CoustemConatiner({super.key,
  required this.title,
    required this.onpress
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onpress,
      child: Container(
        height: 150,
        width: 150,
        decoration: BoxDecoration(
            color: kbluecolor,
            gradient: LinearGradient(colors: [kWhitecolor,kbluecolor,klightGreencolor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold
            ),
          ),
        ),
      ),
    );
  }
}
