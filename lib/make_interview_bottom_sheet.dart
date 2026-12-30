import 'package:flutter/material.dart';
import 'package:mommy_app/db/realtime_repository.dart';
import 'package:mommy_app/models/interview_model.dart';
import 'package:mommy_app/models/user_model.dart';
import 'package:mommy_app/ui/widgets/input_widget.dart';
import 'package:mommy_app/utils/toast_utils.dart';
import 'package:mommy_app/utils/variables.dart';

class MakeInterviewBottomSheet extends StatefulWidget {
  final UserModel? babysitter;
  const MakeInterviewBottomSheet({Key? key, this.babysitter}) : super(key: key);

  @override
  _MakeInterviewBottomSheetState createState() =>
      _MakeInterviewBottomSheetState();
}

class _MakeInterviewBottomSheetState extends State<MakeInterviewBottomSheet> {
  TextEditingController interviewTitle = TextEditingController();
  TextEditingController interviewDescription = TextEditingController();
  TextEditingController interviewLink = TextEditingController();
  bool _isAddingInterview = false;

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
                          Icons.video_call_rounded,
         color: Theme.of(context).primaryColor,
         size: 30,
       ),
      SizedBox(
         width: 10,
       ),
      Text(
         'Make Interview',
         style: TextStyle(
             color: Theme.of(context).primaryColor,
             fontSize: 22,
             fontWeight: FontWeight.bold),
       ),
    ],
  ),
  SizedBox(
    height: 30,
  ),
  MyInputField(
    hint: 'Interview title',
    controller: interviewTitle,
    obsecured: false,
    suffIcon: Icon(
       Icons.title_rounded,
       size: 20,
     ),
  ),
  SizedBox(
    height: 10,
  ),
  Container(
    height: 150,
    decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
             color: Colors.grey.withOpacity(0.3),
             width: 1.5,
           )),
    child: MyInputField(
       hint: 'Interview description',
       controller: interviewDescription,
       obsecured: false,
       maxLines: 5,
       suffIcon: Icon(
          Icons.description,
          size: 20,
        ),
     ),
  ),
  SizedBox(
    height: 10,
  ),
  MyInputField(
    hint: 'Interview link',
    controller: interviewLink,
    obsecured: false,
    suffIcon: Icon(
       Icons.link,
       size: 20,
     ),
  ),
  SizedBox(
    height: 40,
  ),
  _isAddingInterview
      ? Center(
          child: CircularProgressIndicator(
             valueColor: AlwaysStoppedAnimation<Color>(
                  Theme.of(context).primaryColor),
           ),
        )
      : InkWell(
          onTap: () {
             Interview interview = Interview(
                title: interviewTitle.text,
                parentId: userModel!.id,
                babysitterId: widget.babysitter!.id,
                description: interviewDescription.text,
                interviewLink: interviewLink.text,
                status: "pending",
              );
             setState(() {
                _isAddingInterview = true;
              });
             RealtimeRepository()
                  .makeInterview(interview)
                  .then((value) {
                Navigator.pop(context);
              }).catchError((error) {
                showToast(error.message);
                setState(() {
                  _isAddingInterview = false;
                });
              });
           },
          child: Container(
             height: 50,
             width: double.infinity,
             decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(15)),
             child: Center(
                child: _isAddingInterview
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(
                           color: Colors.white,
                         ),
                      )
                    : Text(
                        'Confirm',
                        style: TextStyle(
                             fontSize: 14,
                             color: Colors.white,
                             fontWeight: FontWeight.bold),
                      ),
              ),
           ),
        ),
  Container(
                              height: MediaQuery.of(context).viewInsets.bottom,
                            )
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

