
import 'package:flutter/material.dart';
import 'package:flutter_earth_globe/flutter_earth_globe_controller.dart';
import 'package:flutter_earth_globe/point.dart';
import 'package:flutter_earth_globe/point_connection.dart';

import 'package:flutter/material.dart';
import 'package:flutter_earth_globe/flutter_earth_globe_controller.dart';
import 'package:flutter_earth_globe/point.dart';
import 'package:flutter_earth_globe/point_connection.dart';

import 'package:flutter/material.dart';
import 'package:flutter_earth_globe/flutter_earth_globe_controller.dart';
import 'package:flutter_earth_globe/point.dart';
import 'package:flutter_earth_globe/point_connection.dart';

class LeftPanel extends StatelessWidget {
  final FlutterEarthGlobeController controller;
  final List<Point> points;
  final List<PointConnection> connections;
  final VoidCallback updateState;

  const LeftPanel({
    Key? key,
    required this.controller,
    required this.points,
    required this.connections,
    required this.updateState,
  }) : super(key: key);

  Widget getDividerText(BuildContext context, String text) => Container(
    margin: const EdgeInsets.symmetric(vertical: 10),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [Colors.cyan.shade400, Colors.indigo.shade600],
      ),
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.cyan.withOpacity(0.3),
          blurRadius: 8,
          spreadRadius: 1,
        ),
      ],
    ),
    child: Row(
      children: [
        Expanded(
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.cyanAccent, Colors.indigo.shade700]),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
              fontFamily: 'Montserrat',
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Colors.indigo.shade700, Colors.cyanAccent]),
            ),
          ),
        ),
      ],
    ),
  );

  Widget getListAction(String label, Widget child, {Widget? secondary, bool isRotate = false}) {
    return Card(
      elevation: 6,
      shadowColor: Colors.cyan.withOpacity(0.4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.cyan.shade300.withOpacity(0.2)),
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.black87, Colors.indigo.shade800],
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: isRotate ? 14.0 : 12.0, vertical: isRotate ? 12.0 : 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(
                        color: Colors.cyanAccent,
                        fontWeight: FontWeight.w600,
                        fontSize: isRotate ? 18 : 14,
                        fontFamily: 'Montserrat',
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  child,
                ],
              ),
              if (secondary != null) ...[
                const SizedBox(height: 10),
                secondary,
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: 260,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black, Colors.indigo.shade900],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.cyan.shade300.withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(12, 40, 12, 12), // Extra top padding for notch
          shrinkWrap: true,
          children: [
            getListAction(
              'Rotate',
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Transform.scale(
                    scale: 1.2, // Larger Switch
                    child: Switch(
                      value: controller.isRotating,
                      activeColor: Colors.cyanAccent,
                      activeTrackColor: Colors.cyan.shade300,
                      inactiveThumbColor: Colors.grey.shade600,
                      inactiveTrackColor: Colors.grey.shade800,
                      onChanged: (value) {
                        value ? controller.startRotation() : controller.stopRotation();
                        updateState();
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [Colors.cyan.shade400, Colors.indigo.shade600]),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.cyan.withOpacity(0.3),
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: () => controller.resetRotation(),
                      icon: const Icon(Icons.refresh, color: Colors.black, size: 28), // Larger icon
                      padding: const EdgeInsets.all(10),
                    ),
                  ),
                ],
              ),
              isRotate: true, // Flag to enlarge Rotate section
            ),
            getListAction(
              'Rotation Speed',
              Container(),
              secondary: Slider(
                value: controller.rotationSpeed,
                min: 0.01,
                max: 0.1,
                activeColor: Colors.cyanAccent,
                inactiveColor: Colors.grey.shade700,
                onChanged: controller.isRotating
                    ? (value) {
                  controller.rotationSpeed = value;
                  updateState();
                }
                    : null,
              ),
            ),
            getListAction(
              'Zoom',
              Container(),
              secondary: Slider(
                min: controller.minZoom,
                max: controller.maxZoom,
                value: controller.zoom,
                divisions: 8,
                activeColor: Colors.cyanAccent,
                inactiveColor: Colors.grey.shade700,
                onChanged: (value) {
                  controller.setZoom(value);
                  updateState();
                },
              ),
            ),
            getDividerText(context, 'Points'),
            ...points.map((e) => getListAction(
              e.label ?? '',
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Checkbox(
                    value: controller.points.where((element) => element.id == e.id).isNotEmpty,
                    activeColor: Colors.cyanAccent,
                    checkColor: Colors.black,
                    onChanged: (value) {
                      if (value == true) {
                        controller.addPoint(e);
                      } else {
                        controller.removePoint(e.id);
                      }
                      updateState();
                    },
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () => controller.focusOnCoordinates(e.coordinates, animate: true),
                    icon: const Icon(Icons.location_on, color: Colors.cyanAccent),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.black.withOpacity(0.3),
                      padding: const EdgeInsets.all(8),
                    ),
                  ),
                ],
              ),
              secondary: controller.points.where((element) => element.id == e.id).isNotEmpty
                  ? Slider(
                value: e.style.size / 30,
                min: 0.1,
                max: 1.0,
                activeColor: Colors.cyanAccent,
                inactiveColor: Colors.grey.shade700,
                onChanged: (value) {
                  value = value * 30;
                  controller.updatePoint(e.id, style: e.style.copyWith(size: value));
                  e.style = e.style.copyWith(size: value);
                  updateState();
                },
              )
                  : null,
            )).toList(),
            getDividerText(context, 'Connections'),
            ...connections.map((e) => getListAction(
              e.label ?? '',
              Checkbox(
                value: controller.connections.where((element) => element.id == e.id).isNotEmpty,
                activeColor: Colors.cyanAccent,
                checkColor: Colors.black,
                onChanged: (value) {
                  if (value == true) {
                    controller.addPointConnection(e, animateDraw: true);
                  } else {
                    controller.removePointConnection(e.id);
                  }
                  updateState();
                },
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }
}

