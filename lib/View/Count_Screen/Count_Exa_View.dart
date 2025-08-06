import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state_management/ViewModel/Count_VM.dart';

import '../../Utills/Constant/Colors.dart';

class CountExaView extends StatefulWidget {
  const CountExaView({super.key});

  @override
  State<CountExaView> createState() => _CountExaViewState();
}

class _CountExaViewState extends State<CountExaView> {

  int count = 0;

  @override
  Widget build(BuildContext context) {
    final countProvider = Provider.of<CountProvider>(context, listen: false);
    print('Build');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kbluecolor,
        title: Text(
          'Counter Screen',
          style: TextStyle(
              fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: Center(
        child: Consumer<CountProvider>(builder: (context, value, child){
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children:[
              Text(
              value.count.toString(),
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
              Text(
                'Your Value will be incremented',
                style: TextStyle(
                  fontSize: 20,
                  color: kdarkcolor,
                ),
              )
           ]
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed:  () {
            countProvider.setCout();
          },
        child: Icon(
          Icons.add,
        ),
        backgroundColor: kbluecolor,
      ),
    );
  }
}
