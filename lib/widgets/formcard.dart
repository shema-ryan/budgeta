import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FormCard extends StatefulWidget {
  const FormCard({super.key});

  @override
  State<FormCard> createState() => _FormCardState();
}

class _FormCardState extends State<FormCard> {
  late final  GlobalKey<FormState> _formCardState ;
  late int selectedIndex ; 
  @override
  void initState() {
    super.initState();
    _formCardState = GlobalKey<FormState>();
    selectedIndex = 0 ;
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.height;
    return Form(
      key: _formCardState,
      child: Column(
        children: [
         Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.only(topLeft: Radius.circular(5) , topRight: Radius.circular(5))
          ),
           child: CupertinoSegmentedControl(
            padding:const EdgeInsets.all(10),
            unselectedColor: Colors.grey,
            
            groupValue: selectedIndex,
            children: {
              0:const Text('Expenses'),
              1:const Text('Income'),
            }, onValueChanged: (value){
              setState(() {
                selectedIndex = value ;
              });
            }),
         )  ,
          Container(height: size * 0.5 - 3,
          color: selectedIndex == 0 ? Colors.black : Colors.blue ),
        ]
      ));
  }
}