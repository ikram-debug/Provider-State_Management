import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/Utills/Constant/Colors.dart';
import 'package:state_management/ViewModel/Brightness_VM.dart';

class BrightnessExaView extends StatefulWidget {
  const BrightnessExaView({super.key});

  @override
  State<BrightnessExaView> createState() => _BrightnessExaViewState();
}

class _BrightnessExaViewState extends State<BrightnessExaView> {

  @override
  Widget build(BuildContext context) {
    final brightnessPrivider = Provider.of<BrightnessProvider>(context,  );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kbluecolor,
        title: Text(
          'Brightness Screen',
          style: TextStyle(
              fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: Consumer<BrightnessProvider>(builder: (context, value, chlid){
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Slider(
              min: 0,
              max: 1,
              value: value.value,
              onChanged: (val) {
                value.setBrightness(val);
              },
            ),
            SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                    color: kbluecolor.withOpacity(value.value)
                ),
              ),
            )
          ],
        );
      })
    );
  }
}
