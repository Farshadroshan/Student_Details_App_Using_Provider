import 'package:flutter/material.dart';

class StudentDetialsWidget extends StatelessWidget {
  const StudentDetialsWidget({
    super.key, required this.data, required this.text, 
  });

  final String data;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 5, 20, 10),
      child: Column(
        children: [
          Row(
            children: [
              Text('$text  :', style: TextStyle(fontSize: 20,),),
              SizedBox(width: 10,),
              Text(data,style: TextStyle(fontSize: 20),),
            ],
          )
        ],
      ),
    );
  }
}
