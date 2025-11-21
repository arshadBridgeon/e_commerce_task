
import 'package:e_c_task/const/app_color.dart';
import 'package:e_c_task/screens/home.dart';
import 'package:e_c_task/screens/login.dart';
import 'package:e_c_task/service/auth_service.dart';
import 'package:e_c_task/widgets/my_textfield.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class Ragister extends StatelessWidget {
  Ragister({super.key});

  final FirebaseService firebaseService = FirebaseService();

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register', style: GoogleFonts.poppins(fontSize: 20)),
        backgroundColor: AppColor.appBar,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            MyTextfield(name: 'Username', controller: usernameController),
            Gap(15),

            MyTextfield(name: 'Email', controller: emailController),
            Gap(15),

            MyTextfield(
              name: 'Password',
              controller: passwordController,
            ),
            Gap(20),
            
            ElevatedButton(onPressed: ()async{
              String email = emailController.text;
              String password = passwordController.text;

              final result = await firebaseService.register(email, password);

              if(result == "success"){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => HomePge(),));
              }
            }, child: Text('Register')),
           

            Gap(10),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage(),),
                    );
                  },
                  child: Text(
                    'Already have an account? Login',
                    style: GoogleFonts.poppins(fontSize: 13),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}