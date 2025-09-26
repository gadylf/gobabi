import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../widgets/nav_bar_item.dart';
import 'package:gobabi/presentation/views/widgets/draggable_home_content.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:gobabi/presentation/views/widgets/no_connection_alert.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late GoogleMapController mapController;
  int _selectedIndex = 0;

  File? _profileImage;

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

  void _onNavBarTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _updateProfileImage(File file) {
    setState(() {
      _profileImage = file;
    });
  }

  void _updateProfileImageFromAsset(asset) async {
    if (asset != null) {
      final file = await asset.file;
      if (file != null) {
        setState(() {
          _profileImage = file;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FD),
      body: Stack(
        children: [
          if (_selectedIndex == 0)
            SizedBox.expand(
              child:
                  _isConnected
                      ? Container(
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('assets/images/map.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      )
                      : const NoConnectionAlert(),
            ),
          // Overlay contenu/page
          Align(
            alignment: Alignment.bottomCenter,
            child: DraggableHomeContent(
              profileImage: _profileImage,
              onGalleryPick: _updateProfileImageFromAsset,
              onTakePhoto: (File file) => _updateProfileImage(file),
            ),
          ),
        ],
      ),
      // NavBar personnalisée
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          border: Border(top: BorderSide(color: Colors.grey[300]!, width: 0.5)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            NavBarItem(
              icon: TablerIcons.search,
              label: "Explorer",
              selected: _selectedIndex == 0,
              onTap: () => _onNavBarTap(0),
            ),
            NavBarItem(
              icon: TablerIcons.history,
              label: "Historique",
              selected: _selectedIndex == 1,
              onTap: () => _onNavBarTap(1),
            ),
            NavBarItem(
              icon: TablerIcons.menu_2,
              label: "Menu",
              selected: _selectedIndex == 2,
              onTap: () => _onNavBarTap(2),
            ),
          ],
        ),
      ),
    );
  }
}
