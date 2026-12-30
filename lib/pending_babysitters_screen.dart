import 'package:flutter/material.dart';
import 'package:mommy_app/babysitters/babysitter_details_screen.dart';
import 'package:mommy_app/db/realtime_repository.dart';
import 'package:mommy_app/models/user_model.dart';

class PendingBabySittersScreen extends StatefulWidget {
  const PendingBabySittersScreen({Key? key}) : super(key: key);

  @override
  _PendingBabySittersScreenState createState() =>
      _PendingBabySittersScreenState();
}

class _PendingBabySittersScreenState extends State<PendingBabySittersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
           'Pending Babysitters',
           style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 18.0,
              color: Colors.black,
            ),
         ),
        backgroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: FutureBuilder(
           future: RealtimeRepository().getPendingBabysitters(),
           builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done)
                return Center(
                    child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                       Theme.of(context).primaryColor),
                ));
              if (!snapshot.hasData)
                return Center(
                    child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                       'assets/images/hourglass.png',
                       height: 150,
                     ),
                    SizedBox(
                       height: 10,
                     ),
                    Text('there is no pending babysitters'.toUpperCase())
                  ],
                ));
              List<UserModel> users = (snapshot.data as List<UserModel>);

              return ListView.builder(
                  itemCount: users.length,
                  padding: EdgeInsets.all(16),
  itemBuilder: (context, index) {
    return InkWell(
      onTap: () {
        Navigator.push(
           context,
           MaterialPageRoute(
              builder: (_) => BabysitterDetailsScreen(
                 user: users[index],
               ),
            ),
         );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Container(
           height: 120,
           decoration: BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color: Colors.white,
              boxShadow: [
                 BoxShadow(
                     color: Color.fromRGBO(210, 212, 212, 1),
                     offset: Offset(0, 0),
                     blurRadius: 6,
                     spreadRadius: 0)
               ],
            ),
           child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                 children: [
                   Container(
                     height: 100,
                     width: 120,
                     decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(12),
                       color: Colors.white,
                       boxShadow: [
                          BoxShadow(
                                color: Color.fromRGBO(210, 212, 212, 1),
                                offset: Offset(0, 0),
                                blurRadius: 8,
                                spreadRadius: 0)
                        ],
                     ),
                     child: ClipRRect(
                       borderRadius: BorderRadius.circular(12),
                       child: FadeInImage.assetNetwork(
                          placeholder: 'assets/images/baby.png',
                          image: users[index].photo!,
                          imageErrorBuilder:
                                 (context, error, stackTrace) {
                             return Image.asset(
                                'assets/images/baby.png',
                              );
                           },
                        ),
                     ),
                   ),
                   SizedBox(
                    width: 15,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                             users[index].userName!,
                             maxLines: 2,
                             overflow: TextOverflow.ellipsis,
                             style: TextStyle(
                                 fontSize: 18,
                                 fontWeight: FontWeight.w600),
                           ),
                        ),
                        Row(
                          children: [
                             Expanded(
                                 child: InkWell(
                               onTap: () {
                                 showDialog(
                                     context: context,
                                     builder:
                                         (BuildContext context) {
                                       return AlertDialog(
                                         shape:
                                             RoundedRectangleBorder(
                                           borderRadius:
                                               BorderRadius.circular(
                                                   5),
                                         ),
                                         elevation: 0.0,
                                         backgroundColor:
                                             Colors.white,
                                         content: Padding(
                                           padding:
                                               const EdgeInsets.all(
                                                   10),
                                           child: Text(
                                             "Are you sure to accept this babysitter?",
                                            style: TextStyle(
                                                fontSize: 16,
                                                color: Colors.black,
                                                fontWeight:
                                                    FontWeight
                                                        .bold),
                                          ),
                                        ),
                                        contentPadding:
                                            EdgeInsets.all(0),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              setState(() {
                                                users[index]
                                                        .status =
                                                    'accepted';
                                                RealtimeRepository()
.updatePendingBabysitterStatus(
                                                                users[
                                                                    index]);
                                                        Navigator.pop(
                                                            context);
                                                      });
                                                      },
                                                     child: Text(
                                                        "YES",
                                                        style: TextStyle(
                                                             fontSize: 14,
                                                             color: Colors.red,
                                                             fontWeight:
                                                                 FontWeight
                                                                     .bold),
                                                      ),
                                                   ),
                                                  TextButton(
                                                     onPressed: () {
                                                        setState(() {
                                                           Navigator.pop(
                                                               context);
                                                         });
                                                      },
                                                     child: Text(
                                                        "NO",
                                                        style: TextStyle(
                                                             fontSize: 14,
                                                             color:
                                                                 Colors.black,
                                                             fontWeight:
                                                                 FontWeight
                                                                     .bold),
                                                      ),
                                                   )
                                                ],
                                              );
                                            });
                                      },
                                      child: Container(
                                        height: 40,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                               BorderRadius.circular(5),
                                          color: Theme.of(context)
                                               .primaryColor,
                                        ),
                                        child: Center(
                                          child: Text(
                                             'Accept',
                                             style: TextStyle(
                                                 color: Colors.white,
                                                 fontWeight: FontWeight.w600,
                                                 fontSize: 16),
                                           ),
                                        ),
                                      ),
                                    )),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                        child: InkWell(
                                      onTap: () {
                                        showDialog(
                                            context: context,
                                            builder:
                                                (BuildContext context) {
                                              return AlertDialog(
                                                shape:
                                                    RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          5),
                                                ),
                                                elevation: 0.0,
                                                backgroundColor:
                                                    Colors.white,
                                                content: Padding(
                                                  padding:
                                                      const EdgeInsets.all(
                                                          10),
                                                  child: Text(
                                                    "Are you sure to reject this babysitter?",
                                                    style: TextStyle(
                                                        fontSize: 16,
                                                        color: Colors.black,
                                                        fontWeight:
                                                            FontWeight
                                                                .bold),
                                                  ),
                                               ),
                                               contentPadding:
                                                   EdgeInsets.all(0),
                                               actions: [
                                                 TextButton(
                                                   onPressed: () {
                                                     setState(() {
                                                       users[index]
                                                               .status =
                                                           'rejected';
                                                       RealtimeRepository()
.updatePendingBabysitterStatus(
                                                                users[
                                                                    index]);
                                                        Navigator.pop(
                                                            context);
                                                      });
                                                   },
                                                   child: Text(
                                                     "YES",
                                                     style: TextStyle(
                                                         fontSize: 14,
                                                         color: Colors.red,
                                                         fontWeight:
                                                             FontWeight
                                                                 .bold),
                                                                        ),
                                                                     ),
                                                                    TextButton(
                                                                       onPressed: () {
                                                                          setState(() {
                                                                             Navigator.pop(
                                                                                 context);
                                                                           });
                                                                        },
                                                                       child: Text(
                                                                          "NO",
                                                                          style: TextStyle(
                                                                               fontSize: 14,
                                                                               color:
                                                                                   Colors.black,
                                                                               fontWeight:
                                                                                   FontWeight
                                                                                       .bold),
                                                                        ),
                                                                     )
                                                                  ],
                                                                );
                                                              });
                                                         },
                                                        child: Container(
                                                           height: 40,
                                                           decoration: BoxDecoration(
                                                             borderRadius:
                                                                  BorderRadius.circular(5),
                                                             color: Colors.red,
                                                           ),
                                                           child: Center(
                                                             child: Text(
                                                                'Reject',
                                                                style: TextStyle(
                                                                    color: Colors.white,
                                                                    fontWeight: FontWeight.w600,
                                                                    fontSize: 16),
                                                              ),
                                                           ),
                                                         ),
                                                      ))
                                                    ],
                                                )
                                             ],
                                           ),
                                       )
                                     ],
                                  ),
                                ),
                           ),
                      ),
                 );
               });
         }),
    );
  }
}

