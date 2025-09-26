import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../widgets/draggable_request_course_content.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:gobabi/presentation/views/widgets/no_connection_alert.dart';

class RequestedCourseScreen extends StatefulWidget {
  const RequestedCourseScreen({super.key});

  @override
  State<RequestedCourseScreen> createState() => _RequestedCourseScreenState();
}

class _RequestedCourseScreenState extends State<RequestedCourseScreen> {
  late GoogleMapController mapController;

  bool _isConnected = true;

  late final Connectivity _connectivity;
  late final Stream<ConnectivityResult> _connectivityStream;

  @override
  void initState() {
    super.initState();
    _connectivity = Connectivity();
    _connectivityStream = _connectivity.onConnectivityChanged.expand(
      (results) => results,
    );
    _initConnectivity();
    _connectivityStream.listen((result) {
      setState(() {
        _isConnected = result != ConnectivityResult.none;
      });
    });
  }

  Future<void> _initConnectivity() async {
    final result = await _connectivity.checkConnectivity();
    setState(() {
      _isConnected = result != ConnectivityResult.none;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FD),
      body: Stack(
        children: [
          SizedBox.expand(
            child:
                _isConnected
                    ? Container(
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/map2.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                    : const NoConnectionAlert(),
          ),
          Positioned(
            top: 70,
            right: 31,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset("assets/images/route.png"),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Image.asset("assets/images/destination.png"),
                ),
                Positioned(
                  bottom: -70,
                  right: 70,
                  child: Image.asset("assets/images/pickup.png"),
                ),
                Positioned(
                  bottom: 50,
                  right: -20,
                  child: Image.asset("assets/images/taxi1.png"),
                ),
                Positioned(
                  bottom: 50,
                  right: 220,
                  child: Image.asset("assets/images/taxi2.png"),
                ),
                Positioned(
                  bottom: 58,
                  right: 90,
                  child: Image.asset("assets/images/taxi3.png"),
                ),
                Positioned(
                  bottom: -28,
                  left: 18,
                  child: Image.asset("assets/images/taxi4.png"),
                ),
                Positioned(
                  bottom: -66,
                  right: 223,
                  child: Image.asset("assets/images/taxi5.png"),
                ),
                Positioned(
                  top: -40,
                  right: 238,
                  child: Image.asset("assets/images/taxi6.png"),
                ),
              ],
            ),
          ),
          // Overlay contenu/page
          Align(
            alignment: Alignment.bottomCenter,
            child: DraggableRequestCourseContent(),
          ),
        ],
      ),
    );
  }
}
