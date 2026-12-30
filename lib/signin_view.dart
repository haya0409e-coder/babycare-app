import 'package:flutter/material.dart';
import 'package:mommy_app/db/auth_repository.dart';
import 'package:mommy_app/ui/auth/signup_view.dart';
import 'package:mommy_app/ui/home/admin_main_bottom_nav.dart';
import 'package:mommy_app/ui/home/babysitter_main_bottom_nav.dart';
import 'package:mommy_app/ui/home/main_bottom_nav.dart';
import 'package:mommy_app/ui/widgets/input_widget.dart';
import 'package:mommy_app/utils/string_utils.dart';
import 'package:mommy_app/utils/toast_utils.dart';
import 'package:mommy_app/utils/variables.dart';

class LogInView extends StatefulWidget {
  @override
  _LogInViewState createState() => _LogInViewState();
}

class _LogInViewState extends State<LogInView> {
  bool showPassword = false;
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool? isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
            gradient: LinearGradient(
                end: Alignment.bottomCenter,
                begin: Alignment.topCenter,
                colors: [
              Theme.of(context).primaryColor,
              Theme.of(context).primaryColorLight,
            ])),
        child: SingleChildScrollView(
          child: Stack(
            children: [
              Image.asset('assets/images/baby.png'),
              Padding(
                padding: const EdgeInsets.only(
                    left: 30, right: 30, top: 240, bottom: 30),
                child: Container(
                  height: 510,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15)),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      children: [
                        Text(
                          'SIGN IN',
                          style: TextStyle(
                              fontSize: 25, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(
                          height: 35,
                        ),
  MyInputField(
    controller: email,
    hint: "Email",
    inputType: TextInputType.emailAddress,
    suffIcon: Icon(
       Icons.person_rounded,
       color: Colors.grey[400],
     ),
  ),
  SizedBox(
    height: 15,
  ),
  MyInputField(
    controller: password,
    hint: "Password",
    inputType: TextInputType.emailAddress,
    suffIcon: InkWell(
       child: Icon(
            showPassword
                ? Icons.visibility
                 : Icons.visibility_off,
            color: Colors.grey[400],
            size: 20),
       onTap: () => setState(() {
          showPassword = !showPassword;
        }),
     ),
    obsecured: !showPassword,
  ),
  SizedBox(
    height: 35,
  ),
  InkWell(
    onTap: () {
       if (!email.text.isEmail) {
          showToast("Please enter a valid email");
        } else {
          if (!isLoading!) {
            setState(() {
              isLoading = true;
            });
            AuthRepository()
                 .login(email.text, password.text)
                 .then((value) {
              setState(() {
                isLoading = false;
                showToast("Logged in successfully");
                userModel = value;
                if (userModel!.role == "Admin") {
                   Navigator.push(
                     context,
                     MaterialPageRoute(
                        builder: (_) => AdminMainBottomNav(),
                      ),
                   );
                 } else if (userModel!.role == "Parent") {
                   Navigator.push(
                     context,
                     MaterialPageRoute(
                        builder: (_) => MainBottomNav(),
                       ),
                    );
                  } else if (userModel!.role ==
                      "Babysitter") {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                         builder: (_) =>
                             BabysitterMainBottomNav(),
                       ),
                    );
                  }
                });
              }).catchError((error) {
                showToast(error.message);
                setState(() {
                  isLoading = false;
                  password.clear();
                  email.clear();
                });
              });
          }
      }
     },
    child: Container(
       height: 50,
       width: double.infinity,
       decoration: BoxDecoration(
            color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.circular(15)),
       child: Center(
          child: isLoading!
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(
                     color: Colors.white,
                   ),
                )
              : Text(
                  'Sign in',
                  style: TextStyle(
                       fontSize: 14,
                       color: Colors.white,
                       fontWeight: FontWeight.bold),
                ),
        ),
     ),
  ),
  SizedBox(
    height: 35,
  ),
  Row(
    children: [
       Expanded(
          child:
              Container(height: 1, color: Colors.grey[400]),
        ),
       SizedBox(
          width: 15,
        ),
                                            Text(
                                               'Or',
                                               style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.grey[400],
                                                ),
                                             ),
                                            SizedBox(
                                               width: 15,
                                             ),
                                            Expanded(
                                               child:
                                                    Container(height: 1, color: Colors.grey[400]),
                                             ),
                                          ],
                                         ),
                                        SizedBox(
                                           height: 35,
                                         ),
                                        SizedBox(
                                           height: 14,
                                         ),
                                        Row(
                                           mainAxisAlignment: MainAxisAlignment.center,
                                           children: [
                                              Text(
                                                 "Don't have an account? ",
                                                 style: TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.grey[400],
                                                  ),
                                               ),
                                              InkWell(
                                                 onTap: () => Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (BuildContext context) =>
                                                              SignupView())),
                                                 child: Text(
                                                    'SIGN UP',
                                                    style: TextStyle(
                                                        decoration: TextDecoration.underline,
                                                        fontSize: 14,
                                                        color: Colors.grey[400],
                                                        fontWeight: FontWeight.bold),
                                                  ),
                                               ),
                                            ],
                                         )
                                      ],
                                 ),
                            ),
                          ),
                     ),
                  ],
                ),
             ),
           ),
      );
  }
}

