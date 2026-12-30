import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocode/geocode.dart';
import 'package:mommy_app/db/auth_repository.dart';
import 'package:mommy_app/models/user_model.dart';
import 'package:mommy_app/ui/auth/pick_address.dart';
import 'package:mommy_app/ui/auth/signin_view.dart';
import 'package:mommy_app/ui/home/admin_main_bottom_nav.dart';
import 'package:mommy_app/ui/home/babysitter_main_bottom_nav.dart';
import 'package:mommy_app/ui/home/main_bottom_nav.dart';
import 'package:mommy_app/ui/widgets/input_widget.dart';
import 'package:mommy_app/utils/string_utils.dart';
import 'package:mommy_app/utils/toast_utils.dart';
import 'package:mommy_app/utils/variables.dart';

class SignupView extends StatefulWidget {
  @override
  _SignupViewState createState() => _SignupViewState();
}

class _SignupViewState extends State<SignupView> {
  bool showPassword = false;
  int val = 0;
  int selectedBody = 0;
  late List<Widget> body;
  String role = "Parent";
  Coordinates? coordinates;
  TextEditingController userName = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController cv = TextEditingController();
  TextEditingController location = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController nationalId = TextEditingController();
  String? cvPath;
  String? cvName;
  List<String>? extensions;
  String? cvUrl;
  bool? isLoading = false;
  String? status;

  @override
  Widget build(BuildContext context) {
    body = [
      Column(
        children: [
          MyInputField(
            controller: userName,
            hint: "User name",
            inputType: TextInputType.text,
            suffIcon: Icon(
               Icons.person_rounded,
               color: Colors.grey[400],
             ),
          ),
  SizedBox(
    height: 10,
  ),
  MyInputField(
    controller: email,
    hint: "Email",
    inputType: TextInputType.emailAddress,
    suffIcon: Icon(
       Icons.email_rounded,
       color: Colors.grey[400],
     ),
  ),
  SizedBox(
    height: 10,
  ),
  MyInputField(
    controller: phone,
    hint: "Phone number",
    inputType: TextInputType.phone,
    maxLength: 10,
    suffIcon: Icon(
       Icons.phone,
       color: Colors.grey[400],
     ),
  ),
  SizedBox(
    height: 10,
  ),
  InkWell(
    onTap: () {
       Navigator.of(context).push(
          MaterialPageRoute(
             builder: (context) => AddAddressScreen(
                setAddress: (newAddress, coordinate) {
                   coordinates = coordinate;
                   location.text = newAddress;
                   setState(() {});
                 },
              ),
           ),
        );
     },
    child: IgnorePointer(
       ignoring: true,
       child: MyInputField(
          controller: location,
          hint: "Location",
          inputType: TextInputType.phone,
          suffIcon: Icon(
             Icons.location_on,
             color: Colors.grey[400],
           ),
        ),
     ),
  ),
  SizedBox(
    height: 10,
  ),
  MyInputField(
    controller: nationalId,
         hint: "National ID",
         inputType: TextInputType.number,
       ),
      SizedBox(
         height: 10,
       ),
      MyInputField(
         controller: password,
         hint: "Password",
         inputType: TextInputType.emailAddress,
         suffIcon: InkWell(
            child: Icon(
                 showPassword ? Icons.visibility : Icons.visibility_off,
                 color: Colors.grey[400],
                 size: 20),
            onTap: () => setState(() {
               showPassword = !showPassword;
             }),
          ),
         obsecured: !showPassword,
       ),
    ],
  ),
  Column(
    children: [
      MyInputField(
        controller: userName,
        hint: "User name",
        inputType: TextInputType.text,
        suffIcon: Icon(
           Icons.person_rounded,
           color: Colors.grey[400],
         ),
      ),
      SizedBox(
        height: 10,
      ),
      MyInputField(
        controller: email,
        hint: "Email",
        inputType: TextInputType.emailAddress,
        suffIcon: Icon(
           Icons.email_rounded,
           color: Colors.grey[400],
         ),
      ),
      SizedBox(
        height: 10,
      ),
      InkWell(
        onTap: () {
           uploadCV();
         },
        child: IgnorePointer(
           ignoring: true,
           child: MyInputField(
             controller: cv,
             hint: "CV",
             inputType: TextInputType.phone,
             suffIcon:
            Icon(Icons.attach_file_rounded, color: Colors.grey[400]),
      ),
     ),
  ),
  SizedBox(
    height: 10,
  ),
  InkWell(
    onTap: () {
       Navigator.of(context).push(
          MaterialPageRoute(
             builder: (context) => AddAddressScreen(
                setAddress: (newAddress, coordinate) {
                   coordinates = coordinate;
                   location.text = newAddress;
                   setState(() {});
                 },
              ),
           ),
        );
     },
    child: IgnorePointer(
       ignoring: true,
       child: MyInputField(
          controller: location,
          hint: "Location",
          inputType: TextInputType.phone,
          suffIcon: Icon(
             Icons.location_on,
             color: Colors.grey[400],
           ),
        ),
     ),
  ),
  SizedBox(
    height: 10,
  ),
  MyInputField(
    controller: nationalId,
    hint: "National ID",
    inputType: TextInputType.number,
  ),
  SizedBox(
    height: 10,
  ),
  MyInputField(
    controller: password,
    hint: "Password",
    inputType: TextInputType.emailAddress,
    suffIcon: InkWell(
       child: Icon(
             showPassword ? Icons.visibility : Icons.visibility_off,
             color: Colors.grey[400],
             size: 20),
       onTap: () => setState(() {
          showPassword = !showPassword;
        }),
     ),
    obsecured: !showPassword,
  ),
         ],
     )
    ];
    return DefaultTabController(
      length: 2,
      child: Scaffold(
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
                    // height: 600,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15)),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children: [
                          buildTabBar(),
                          SizedBox(
                            height: 20,
                          ),
                          body[selectedBody],
                          SizedBox(
                            height: 20,
                          ),
                          InkWell(
                            onTap: () async {
                              if (!email.text.isEmail) {
                                showToast("Please enter a valid email");
                              } else if (!(password.text.atLeastOneUpper &&
                                  password.text.atLeastOneLower)) {
                                showToast(
                                    "Please enter password must be contains at least one upper letter and one lower letter");
                              } else {
                                if (!isLoading!) {
                                  setState(() {
                                    isLoading = true;
                                  });
                                  final valid = await AuthRepository()
                                       .usernameCheck(userName.text);
                                  if (!valid) {
                                    showToast("Username is already exist");
                                    setState(() {
                                     isLoading = false;
                                   });
                                 } else {
                                   UserModel user = UserModel(
                                       userName: userName.text,
                                       email: email.text,
                                       phone: phone.text,
                                       address: location.text,
                                       lat: coordinates!.latitude,
                                       long: coordinates!.longitude,
                                       role: role,
                                       cvName: cvName,
                                       cvUrl: cvUrl,
                                       status: status,
                                       nationalId: nationalId.text,
                                       photo:
 "https://example.com/logo.jpg");
                                     AuthRepository()
                                         .signup(email.text, password.text, user)
                                         .then((value) {
                                       isLoading = false;
                                       showToast("Account created successfully");
                                       userModel = value;
                                       setState(() {});
                                       if (userModel!.role == "Admin") {
                                         Navigator.push(
                                           context,
                                           MaterialPageRoute(
                                              builder: (_) =>
                                                  AdminMainBottomNav(),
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
                                   }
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
                 'Sign up',
                 style: TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
               ),
       ),
    ),
  ),
  SizedBox(
    height: 20,
  ),
  Row(
    children: [
       Expanded(
          child: Container(
              height: 1, color: Colors.grey[400]),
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
          child: Container(
              height: 1, color: Colors.grey[400]),
        ),
     ],
  ),
  SizedBox(
    height: 20,
  ),
  Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
       Text(
          "Already have an account? ",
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
                                                                  LogInView())),
                                                      child: Text(
                                                        'SIGN IN',
                                                        style: TextStyle(
                                                            fontSize: 14,
                                                            decoration: TextDecoration.underline,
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
           ),
      );
  }

  buildTabBar() {
    return TabBar(
      onTap: (int index) {
        setState(() {
           val = index;
           selectedBody = index;
           if (val == 0) {
             role = "Parent";
           } else {
             role = "Babysitter";
             status = "pending";
           }
           userName.clear();
           email.clear();
           phone.clear();
           cv.clear();
           location.clear();
           password.clear();
         });
      },
      labelColor: Colors.black,
      unselectedLabelColor: Colors.grey.withOpacity(0.8),
      indicator: BoxDecoration(),
      tabs: [
        Tab(
           child: Container(
             height: double.infinity,
             width: double.infinity,
             decoration: BoxDecoration(
                    border: Border(
                       bottom: BorderSide(
                            color: val == 0 ? Colors.black : Colors.transparent,
                            width: 1),
                     ),
                  ),
                 child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                       "Parent",
                       style: TextStyle(
                          fontSize: 14,
                        ),
                     ),
                  ),
               ),
              ),
             Tab(
                child: Container(
                   height: double.infinity,
                   width: double.infinity,
                   decoration: BoxDecoration(
                      border: Border(
                         bottom: BorderSide(
                              color: val == 1 ? Colors.black : Colors.transparent,
                              width: 1),
                       ),
                    ),
                   child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                         "Babysitter",
                         style: TextStyle(
                            fontSize: 14,
                          ),
                       ),
                    ),
                 ),
              ),
           ],
      );
  }

  void uploadCV() async {
    File? file;
    try {
      {
        FilePickerResult? result = await FilePicker.platform.pickFiles(
          type: FileType.custom,
          allowedExtensions: ['pdf', 'docx'],
        );
        if (result != null) {
          file = File(result.files.single.path!);
          cvPath = result.files.single.path!;
          cvName = result.files.single.path!.split('/').last;
        }
      }
    } on PlatformException catch (e) {
      debugPrint("Unsupported operation" + e.toString());
    }
    if (!mounted) return;

    cvName = cvPath!.split('/').last;
    cv.text = cvName!;
    setState(() {});
    var storageReference =
        FirebaseStorage.instance.ref().child("cvs").child("$cvPath");
    var uploadTask = storageReference.putFile(file!);
    await uploadTask.whenComplete(() => debugPrint('File Uploaded'));

    storageReference.getDownloadURL().then((fileURL) {
      setState(() {
        cvUrl = fileURL;
        debugPrint(cvUrl);
      });
    });
  }
}

