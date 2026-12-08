import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:revision_b/Library/Custom/CustomTextField.dart';
import 'package:revision_b/Library/Providers/AuthProvider.dart';
import 'package:revision_b/Library/UI/BookShopScreen.dart';
import 'package:revision_b/Library/UI/LoginScreen.dart';

class Signupscreen extends StatelessWidget {
  Signupscreen({super.key});
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  final _key = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final providerObject = Provider.of<Authprovider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Sign Up')),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/sin.png'),
            const SizedBox(height: 15),
            Form(
              key: _key,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Customtextfield(
                    isPass: false,
                    hinttxt: 'Email',
                    urIcon: Icons.email_outlined,
                    isEmail: true,
                    txtController: emailController,
                  ),
                  Customtextfield(
                    isPass: true,
                    hinttxt: 'Password',
                    urIcon: Icons.lock_outline,
                    isEmail: false,
                    txtController: passController,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: () async {
                if (_key.currentState!.validate()) {
                  await providerObject.registerReq(
                    email: emailController.text,
                    password: passController.text,
                  );
                  if (providerObject.registerModel!.statusCode == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(providerObject.registerModel!.message),
                      ),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Bookshopscreen()),
                    );
                  } else if (providerObject.registerModel!.statusCode ==
                      false) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(providerObject.registerModel!.message),
                      ),
                    );
                    emailController.clear();
                    passController.clear();
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrangeAccent,
                fixedSize: Size(375, 50),
              ),
              child: Text('Sign Up'),
            ),
            const SizedBox(height: 25),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Loginscreen()),
                );
              },
              child: Text('Already have account? login'),
            ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
