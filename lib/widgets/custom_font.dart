import 'package:flutter/widgets.dart';
class CustomFont extends StatelessWidget {
 const CustomFont({
   super.key,
   required this.text,
   required this.fontSize,
   required this.color,
   this.fontWeight = FontWeight.normal,
   this.fontStyle = FontStyle.normal,
 });
 final String text;
 final double fontSize;
 final Color color;
 final FontWeight fontWeight;
 final FontStyle fontStyle;
 @override
 Widget build(BuildContext context) {
   return Text(
     text,
     style: TextStyle(
       fontSize: fontSize,
       color: color,
       fontWeight: fontWeight,
       fontStyle: fontStyle,
     ),
   );
 }
}