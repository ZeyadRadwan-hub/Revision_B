import 'package:flutter/material.dart';

class Customtextfield extends StatelessWidget {
  Customtextfield({
    super.key,
    required this.isPass,
    required this.hinttxt,
    required this.urIcon,
    required this.isEmail,
    required this.txtController,
  });
  bool isPass;
  bool isEmail;
  String hinttxt;
  IconData urIcon;
  TextEditingController txtController;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: TextFormField(
        validator: (value) {
          if (value == null) {
            return 'Plz u Should Fill The Text Box';
          }
          if (isEmail) {
            if (!value.contains('@')) {
              return 'Plz Write Correct Email';
            }
          }
          return null;
        },
        controller: txtController,
        obscureText: isPass,
        decoration: InputDecoration(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(50)),
          hintText: hinttxt,
          prefixIcon: Icon(urIcon),
        ),
      ),
    );
  }
}
