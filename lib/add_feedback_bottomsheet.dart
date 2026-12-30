import 'package:flutter/material.dart' hide Feedback;
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:mommy_app/db/auth_repository.dart';
import 'package:mommy_app/db/realtime_repository.dart';
import 'package:mommy_app/models/feedback_model.dart';
import 'package:mommy_app/models/user_model.dart';
import 'package:mommy_app/ui/widgets/input_widget.dart';
import 'package:mommy_app/utils/toast_utils.dart';
import 'package:mommy_app/utils/variables.dart';

class AddFeedbackBottomSheet extends StatefulWidget {
  final UserModel? babysitter;
  const AddFeedbackBottomSheet({Key? key, this.babysitter}) : super(key: key);

  @override
  _AddFeedbackBottomSheetState createState() => _AddFeedbackBottomSheetState();
}

class _AddFeedbackBottomSheetState extends State<AddFeedbackBottomSheet> {
  TextEditingController descriprion = TextEditingController();
  bool? _isAddingFeedback = false;
  num? rate;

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
                           Icons.feedback_rounded,
         color: Theme.of(context).primaryColor,
         size: 30,
       ),
      SizedBox(
         width: 10,
       ),
      Text(
         'Add Feedback',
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
    hint: 'Description',
    controller: descriprion,
    obsecured: false,
    suffIcon: Icon(
       Icons.reviews_rounded,
       size: 20,
     ),
  ),
  SizedBox(
    height: 20,
  ),
  Center(
    child: RatingBar.builder(
       initialRating: 0,
       minRating: 1,
       direction: Axis.horizontal,
       allowHalfRating: true,
       itemCount: 5,
       itemPadding: EdgeInsets.symmetric(horizontal: 4.0),
       itemBuilder: (context, _) => Icon(
          Icons.star,
          color: Colors.amber,
        ),
       onRatingUpdate: (rating) {
          setState(() {
             rate = rating;
           });
        },
     ),
  ),
  SizedBox(
    height: 40,
  ),
  _isAddingFeedback!
       ? Center(
             child: CircularProgressIndicator(
               valueColor: AlwaysStoppedAnimation<Color>(
                   Theme.of(context).primaryColor),
             ),
           )
        : InkWell(
          onTap: () {
            Feedback feedback = Feedback(
              description: descriprion.text,
              parentId: userModel!.id,
              babysitterId: widget.babysitter!.id,
              rate: rate,
              status: "pending",
            );

             setState(() {
                _isAddingFeedback = true;
              });
             RealtimeRepository()
                  .addFeedback(feedback)
                  .then((value) {
                Navigator.pop(context);
                Navigator.pop(context);
              }).catchError((error) {
                showToast(error.message);
                setState(() {
                  _isAddingFeedback = false;
                });
              });
             UserModel user = widget.babysitter!;
             user.id = widget.babysitter!.id;
             user.userName = widget.babysitter!.userName;
             user.email = widget.babysitter!.email;
             user.address = widget.babysitter!.address;
             user.lat = widget.babysitter!.lat;
             user.long = widget.babysitter!.long;
             user.nationalId = widget.babysitter!.nationalId;
             user.phone = widget.babysitter!.phone;
             AuthRepository().editUserProfile(user);
           },
          child: Container(
             height: 50,
             width: double.infinity,
             decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: BorderRadius.circular(15)),
             child: Center(
                child: _isAddingFeedback!
                    ? Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(
                           color: Colors.white,
                         ),
                      )
                    : Text(
                        'Add',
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

