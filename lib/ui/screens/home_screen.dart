
import 'package:flutter/material.dart';
import 'package:flutter_earth_globe/flutter_earth_globe.dart';
import 'package:flutter_earth_globe/flutter_earth_globe_controller.dart';
import 'package:flutter_earth_globe/globe_coordinates.dart';
import 'package:flutter_earth_globe/point.dart';
import 'package:flutter_earth_globe/point_connection.dart';
import 'package:flutter_earth_globe/point_connection_style.dart';
import 'package:flutter_earth_globe/sphere_style.dart';
import 'package:orbit360/ui/widgets/left_panel.dart';
import 'package:orbit360/ui/widgets/right_panel.dart';

class Home extends StatefulWidget {
  const Home({Key? key}) : super(key: key);

  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  GlobeCoordinates? _hoverCoordinates;
  GlobeCoordinates? _clickCoordinates;
  late FlutterEarthGlobeController _controller;
  String? _selectedSurface;

  final List<String> _textures = [
    'assets/2k_earth-day.jpg',
    'assets/2k_jupiter.jpg',
    'assets/2k_mars.jpg',
    'assets/2k_mercury.jpg',
    'assets/2k_moon.jpg',
    'assets/2k_neptune.jpg',
    'assets/2k_saturn.jpg',
    'assets/2k_stars.jpg',
    'assets/2k_sun.jpg',
    'assets/2k_uranus.jpg',
    'assets/2k_venus_surface.jpg'
  ];

  late List<Point> points;
  late List<PointConnection> connections;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = FlutterEarthGlobeController(
      rotationSpeed: 0.05,
      zoom: 0.5,
      isRotating: true,
      isBackgroundFollowingSphereRotation: true,
      background: Image.asset('assets/2k_stars.jpg').image,
      surface: Image.asset('assets/2k_earth-day.jpg').image,
    );

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..forward();
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    );

    points = [
      Point(
          id: '1',
          coordinates: const GlobeCoordinates(51.5072, 0.1276),
          label: 'London',
          style: const PointStyle(color: Colors.red, size: 8)),
      Point(
          id: '2',
          coordinates: const GlobeCoordinates(40.7128, -74.0060),
          style: const PointStyle(color: Colors.green),
          onHover: () {},
          label: 'New York'),
      Point(
          id: '3',
          coordinates: const GlobeCoordinates(35.6895, 139.6917),
          style: const PointStyle(color: Colors.blue),
          onHover: () {},
          label: 'Tokyo'),
      Point(
          id: '4',
          isLabelVisible: false,
          onTap: () {
            Future.delayed(Duration.zero, () {
              showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: Colors.black87,
                    title: Text('Center', style: TextStyle(color: Colors.cyanAccent)),
                    content: Text('This is the center of the globe', style: TextStyle(color: Colors.white70)),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('OK', style: TextStyle(color: Colors.cyanAccent)),
                      ),
                    ],
                  ));
            });
          },
          coordinates: const GlobeCoordinates(0, 0),
          style: const PointStyle(color: Colors.yellow),
          label: 'Center'),
    ];

    connections = [
      PointConnection(
          id: '1',
          onTap: () {
            showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: Colors.black87,
                  title: Text('London to New York', style: TextStyle(color: Colors.cyanAccent)),
                  content: Text('This is a connection between London and New York', style: TextStyle(color: Colors.white70)),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('OK', style: TextStyle(color: Colors.cyanAccent)),
                    ),
                  ],
                ));
          },
          start: points[0].coordinates,
          end: points[1].coordinates,
          isMoving: true,
          labelBuilder: connectionLabelBuilder,
          isLabelVisible: false,
          curveScale: 1.2,
          style: const PointConnectionStyle(
              type: PointConnectionType.dotted,
              color: Colors.cyan,
              lineWidth: 3,
              dashSize: 8,
              spacing: 12),
          label: 'London to New York'),
      PointConnection(
          start: points[1].coordinates,
          end: points[3].coordinates,
          isMoving: true,
          labelBuilder: connectionLabelBuilder,
          id: '2',
          style: const PointConnectionStyle(type: PointConnectionType.dashed, color: Colors.purpleAccent),
          label: 'New York to Center'),
      PointConnection(
          label: 'Tokyo to Center',
          labelBuilder: connectionLabelBuilder,
          start: points[2].coordinates,
          end: points[3].coordinates,
          curveScale: 1.6,
          id: '3')
    ];

    _controller.onLoaded = () {
      setState(() {
        _selectedSurface = _textures[0];
      });
    };

    for (var point in points) {
      _controller.addPoint(point);
    }
    for (var connection in connections) {
      _controller.addPointConnection(connection);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Widget connectionLabelBuilder(BuildContext context, PointConnection connection, bool isHovering, bool visible) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: isHovering
              ? Colors.cyanAccent.withOpacity(0.9)
              : Colors.purpleAccent.withOpacity(0.7),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 12,
                spreadRadius: 2)
          ]),
      child: Text(
        connection.label ?? '',
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double radius = MediaQuery.of(context).size.width < 500 ? ((MediaQuery.of(context).size.width / 3.5) - 20) : 140;
    final isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      key: _key,
      backgroundColor: Colors.black,
      drawerEnableOpenDragGesture: true,
      endDrawerEnableOpenDragGesture: true,
      drawer: isMobile
          ? Drawer(child: LeftPanel(controller: _controller, points: points, connections: connections, updateState: () => setState(() {})))
          : null,
      endDrawer: isMobile
          ? Drawer(child: RightPanel(controller: _controller, textures: _textures, selectedSurface: _selectedSurface, updateState: () => setState(() {})))
          : null,
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black, Colors.indigo.shade900],
              ),
            ),
          ),
          FadeTransition(
            opacity: _fadeAnimation,
            child: FlutterEarthGlobe(
              onZoomChanged: (zoom) => setState(() {}),
              onTap: (coordinates) => setState(() => _clickCoordinates = coordinates),
              onHover: (coordinates) => setState(() => _hoverCoordinates = coordinates),
              controller: _controller,
              radius: radius,
            ),
          ),
          Positioned(
            top: 40,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Colors.cyan.shade400, Colors.purple.shade600],
                ),
                boxShadow: [
                  BoxShadow(color: Colors.cyan.shade300.withOpacity(0.5), blurRadius: 15, spreadRadius: 2),
                  BoxShadow(color: Colors.purple.shade300.withOpacity(0.3), blurRadius: 20, spreadRadius: -2),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(colors: [Colors.cyanAccent, Colors.purple.shade700]),
                    ),
                    child: const Center(child: Icon(Icons.public, color: Colors.black, size: 26)),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Orbit360',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      Text(
                        'by Manahil Tareen',
                        style: TextStyle(
                          color: Colors.cyanAccent,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.star_border, color: Colors.amberAccent, size: 24),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 60,
            left: 10,
            child: isMobile
                ? IconButton.filled(
              onPressed: () => _key.currentState?.openDrawer(),
              style: IconButton.styleFrom(
                backgroundColor: Colors.cyan.shade400,
                padding: const EdgeInsets.all(12),
              ),
              icon: const Icon(Icons.menu, color: Colors.black),
            )
                : LeftPanel(
              controller: _controller,
              points: points,
              connections: connections,
              updateState: () => setState(() {}),
            ),
          ),
          Positioned(
            top: 60,
            right: 10,
            child: isMobile
                ? IconButton.filled(
              onPressed: () => _key.currentState?.openEndDrawer(),
              style: IconButton.styleFrom(
                backgroundColor: Colors.purple.shade400,
                padding: const EdgeInsets.all(12),
              ),
              icon: const Icon(Icons.add, color: Colors.black),
            )
                : RightPanel(
              controller: _controller,
              textures: _textures,
              selectedSurface: _selectedSurface,
              updateState: () => setState(() {}),
            ),
          ),
          Positioned(
            bottom: 20,
            width: MediaQuery.of(context).size.width,
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              children: [
                SizedBox(
                  width: 280,
                  child: Card(
                    elevation: 8,
                    shadowColor: Colors.cyan.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: Colors.cyan.shade300, width: 2),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Colors.black87, Colors.indigo.shade800],
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.touch_app, color: Colors.cyanAccent, size: 24),
                                const SizedBox(width: 8),
                                Text(
                                  'Click Coordinates',
                                  style: TextStyle(
                                    color: Colors.cyanAccent,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    fontFamily: 'Montserrat',
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                              decoration: BoxDecoration(
                                color: Colors.cyan.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.location_on, size: 20, color: Colors.cyanAccent),
                                  const SizedBox(width: 6),
                                  const Text('Lat: ', style: TextStyle(color: Colors.white70, fontFamily: 'Montserrat')),
                                  Text(
                                    '${_clickCoordinates?.latitude?.toStringAsFixed(4) ?? 0}',
                                    style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontFamily: 'Montserrat'),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                              decoration: BoxDecoration(
                                color: Colors.cyan.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.explore, size: 20, color: Colors.cyanAccent),
                                  const SizedBox(width: 6),
                                  const Text('Lon: ', style: TextStyle(color: Colors.white70, fontFamily: 'Montserrat')),
                                  Text(
                                    '${_clickCoordinates?.longitude?.toStringAsFixed(4) ?? 0}',
                                    style: const TextStyle(color: Colors.cyanAccent, fontWeight: FontWeight.bold, fontFamily: 'Montserrat'),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}