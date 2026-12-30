import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mommy_app/ui/auth/signin_view.dart';
import 'package:mommy_app/utils/variables.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LogoutBottomSheet extends StatefulWidget {
  const LogoutBottomSheet({Key? key}) : super(key: key);
  @override
  _LogoutBottomSheetState createState() => _LogoutBottomSheetState();
}

class _LogoutBottomSheetState extends State<LogoutBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 1,
      child: Container(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 8,
              width: 65,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5), color: Colors.white),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25)),
                  color: Colors.white),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 30,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.exit_to_app_rounded,
                          size: 30,
                          color: Colors.red,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          'Logout',
                          style: TextStyle(
                              color: Colors.red,
                                         fontSize: 22,
                                         fontWeight: FontWeight.bold),
                                  ),
                               ],
                            ),
                           SizedBox(
                              height: 28,
                            ),
                           Text(
                              'Are you sure to log out of the application?',
                              style: TextStyle(
                                 color: Colors.grey,
                                 fontSize: 18,
                               ),
                            ),
                           SizedBox(
                              height: 40,
                            ),
                           InkWell(
                              onTap: () async {
                                 SharedPreferences preferences =
                                       await SharedPreferences.getInstance();
                                 preferences.remove('isLogined');
                                 preferences.remove('user');
                                 preferences.clear();
                                 userModel = null;
                                 FirebaseAuth.instance.signOut().then((value) {
                                    Navigator.of(context).pushAndRemoveUntil(
                                         MaterialPageRoute(
                                             builder: (context) => LogInView()),
                                         (route) => false);
                                  });
                               },
                              child: Container(
                                 height: 50,
                                 width: double.infinity,
                                 decoration: BoxDecoration(
                                       color: Colors.red,
                                       borderRadius: BorderRadius.circular(15)),
                                 child: Center(
                                    child: Text(
                                       'Logout',
                                       style: TextStyle(
                                           fontSize: 14,
                                           color: Colors.white,
                                           fontWeight: FontWeight.bold),
                                     ),
                                  ),
                               ),
                            ),
                         ],
                      ),
                   ),
                ),
             ],
          ),
       ),
    );
  }
}

