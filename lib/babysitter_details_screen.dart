import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mommy_app/babysitters/pdf_viewer.dart';
import 'package:mommy_app/feedbacks/babysitter_feedbacks_screen.dart';
import 'package:mommy_app/models/user_model.dart';
import 'package:mommy_app/requests/add_request_screen.dart';
import 'package:mommy_app/utils/variables.dart';
import 'package:path_provider/path_provider.dart';

class BabysitterDetailsScreen extends StatefulWidget {
  final UserModel? user;
  const BabysitterDetailsScreen({super.key, this.user});

  @override
  State<BabysitterDetailsScreen> createState() =>
      _BabysitterDetailsScreenState();
}

class _BabysitterDetailsScreenState extends State<BabysitterDetailsScreen> {
  Completer<GoogleMapController> _controller = Completer();
  String remotePDFpath = "";
  bool? isLoading = false;
  @override
  void initState() {
    super.initState();
  }

  Future<File> createFileOfPdfUrl() async {
    Completer<File> completer = Completer();
    debugPrint("Start download file from internet!");
    try {
      final url = widget.user!.cvUrl!;
      final filename = url.substring(url.lastIndexOf("/") + 1);
      var request = await HttpClient().getUrl(Uri.parse(url));
      var response = await request.close();
      var bytes = await consolidateHttpClientResponseBytes(response);
      var dir = await getApplicationDocumentsDirectory();
      debugPrint("Download files");
      debugPrint("${dir.path}/$filename");
      File file = File("${dir.path}/$filename");

      await file.writeAsBytes(bytes, flush: true);
      completer.complete(file);
    } catch (e) {
      throw Exception('Error parsing asset file!');
    }

    return completer.future;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: userModel!.role == "Parent"
          ? Container(
          width: 180,
          child: FloatingActionButton(
            backgroundColor: Theme.of(context).primaryColor,
            isExtended: true,
            shape: RoundedRectangleBorder(
               borderRadius: BorderRadius.all(
                  Radius.circular(50.0),
                ),
             ),
            child: Container(
               height: 55,
               decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                     Radius.circular(50.0),
                   ),
                ),
               child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 25,
                      ),
                     SizedBox(
                        width: 5,
                      ),
                     Text(
                        'Send Request',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      )
                   ],
                ),
             ),
            onPressed: () {
               Navigator.push(
                  context,
                  MaterialPageRoute(
                     builder: (_) => AddRequestScreen(),
                   ),
                );
             },
          ),
          )
       : SizedBox.shrink(),
  appBar: AppBar(
    title: Text(
      'Babysitter Details',
      style: TextStyle(
         fontWeight: FontWeight.w700,
         fontSize: 18.0,
         color: Colors.black,
       ),
    ),
    leading: IconButton(
         onPressed: () {
            Navigator.pop(context);
        },
        icon: Icon(
          Icons.arrow_back_ios_rounded,
          color: Colors.black,
        )),
    centerTitle: true,
    backgroundColor: Colors.white,
  ),
  body: SingleChildScrollView(
    child: Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                   Container(
                      height: 120,
                      width: 120,
                      decoration: BoxDecoration(
                         boxShadow: [
                            BoxShadow(
                                color: Color.fromRGBO(210, 212, 212, 1),
                                offset: Offset(0, 0),
                                blurRadius: 8,
                                spreadRadius: 0)
                          ],
                         shape: BoxShape.circle,
                         color: Color(0xffefefef),
                         border: Border.all(
                            color: Color(0xffd9d9d9),
                            width: 1,
                          ),
                         image: DecorationImage(
                              image: NetworkImage(widget.user!.photo!),
                              fit: BoxFit.cover),
                       ),
                    ),
                   SizedBox(
                      width: 20,
                    ),
                   Text(
                      "Name: " + widget.user!.userName!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                 ],
              ),
              SizedBox(
                height: 25,
              ),
              Text(
                "National ID: " + widget.user!.nationalId!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
  ),
  SizedBox(
    height: 10,
  ),
  Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
       Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
             "CV: ",
             maxLines: 2,
             overflow: TextOverflow.ellipsis,
             style: TextStyle(
                   fontSize: 16, fontWeight: FontWeight.w600),
           ),
        ),
       Expanded(
          child: TextButton(
             onPressed: () {
                setState(() {
                   isLoading = true;
                 });
                createFileOfPdfUrl().then((f) {
                   setState(() {
                     remotePDFpath = f.path;
                   });
                 }).then((value) {
                   setState(() {
                     isLoading = false;
                   });
                   if (remotePDFpath.isNotEmpty) {
                     Navigator.push(
                       context,
                       MaterialPageRoute(
                          builder: (context) => PDFScreen(
                             path: remotePDFpath,
                             name: widget.user!.cvName!,
                           ),
                        ),
                     );
                   }
                 });
              },
             child: Text(
                widget.user!.cvUrl!,
                style: TextStyle(
                     fontSize: 16, fontWeight: FontWeight.w600),
              ),
           ),
        ),
     ],
  ),
  SizedBox(
    height: 10,
  ),
  Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
       Icon(
         Icons.location_on_rounded,
         color: Theme.of(context).primaryColor,
       ),
      SizedBox(
         width: 4,
       ),
      Expanded(
         child: Text(
            "Location: " + widget.user!.address!,
            style: TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600),
          ),
       )
    ],
  ),
  SizedBox(
    height: 10,
  ),
  ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Container(
       width: double.infinity,
       height: 200,
       child: GoogleMap(
          mapType: MapType.normal,
          initialCameraPosition: CameraPosition(
             target: LatLng(widget.user!.lat!.toDouble(),
                   widget.user!.long!.toDouble()),
             zoom: 9,
           ),
          onMapCreated: (GoogleMapController controller) {
             _controller.complete(controller);
           },
          myLocationButtonEnabled: false,
          myLocationEnabled: false,
          scrollGesturesEnabled: true,
          markers: Set.of(
              [
                Marker(
                   markerId: MarkerId("1"),
                   position: LatLng(widget.user!.lat!.toDouble(),
                       widget.user!.long!.toDouble()),
                   visible: true,
                 )
              ],
           ),
        ),
     ),
  ),
  SizedBox(
    height: 50,
  ),
  InkWell(
    onTap: () {
       Navigator.push(
          context,
          MaterialPageRoute(
             builder: (_) => BabysitterFeedbackScreen(
                babysitter: widget.user,
              ),
                             ),
                        );
                        },
                       child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                             color: Colors.white,
                             boxShadow: [
                                BoxShadow(
                                      color: Color.fromRGBO(210, 212, 212, 1),
                                      offset: Offset(0, 0),
                                      blurRadius: 8,
                                      spreadRadius: 0)
                              ],
                             borderRadius: BorderRadius.all(Radius.circular(12)),
                           ),
                          child: Padding(
                             padding: EdgeInsets.all(16),
                             child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                   Text(
                                      "Feedback",
                                      style: TextStyle(
                                         fontSize: 20,
                                         fontWeight: FontWeight.w700,
                                       ),
                                    ),
                                   Icon(
                                      Icons.arrow_forward_rounded,
                                      color: Theme.of(context).primaryColor,
                                      size: 30,
                                    )
                                 ],
                              ),
                           ),
                        ),
                     ),
                    SizedBox(
                       height: 130,
                     )
                  ],
                  ),
               ),
              isLoading!
                    ? Container(
                         height: MediaQuery.of(context).size.height,
                         width: double.infinity,
                         color: Colors.black.withOpacity(0.5),
                         child: Center(
                           child: CircularProgressIndicator(
                              color: Theme.of(context).primaryColor,
                            ),
                         ),
                       )
                     : SizedBox.shrink()
            ],
         ),
       ),
  );
  }
}

