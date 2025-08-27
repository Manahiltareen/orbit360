
import 'package:flutter/material.dart';
import 'package:flutter_earth_globe/flutter_earth_globe_controller.dart';
import 'package:flutter_earth_globe/sphere_style.dart';

class RightPanel extends StatefulWidget {
  final FlutterEarthGlobeController controller;
  final List<String> textures;
  final String? selectedSurface;
  final VoidCallback updateState;

  const RightPanel({
    Key? key,
    required this.controller,
    required this.textures,
    required this.selectedSurface,
    required this.updateState,
  }) : super(key: key);

  @override
  _RightPanelState createState() => _RightPanelState();
}

class _RightPanelState extends State<RightPanel> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  String? _localSelectedSurface;

  @override
  void initState() {
    super.initState();
    _localSelectedSurface = widget.selectedSurface;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..forward();
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void didUpdateWidget(RightPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedSurface != oldWidget.selectedSurface) {
      setState(() {
        _localSelectedSurface = widget.selectedSurface;
      });
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTextureTap(String texture) {
    setState(() {
      _localSelectedSurface = texture; // Update local state for immediate feedback
    });
    widget.controller.loadSurface(Image.asset(texture).image);
    if (texture.contains('sun') || texture.contains('venus') || texture.contains('mars')) {
      widget.controller.setSphereStyle(
        SphereStyle(shadowColor: Colors.orangeAccent.withOpacity(0.9), shadowBlurSigma: 25),
      );
    } else {
      widget.controller.setSphereStyle(const SphereStyle());
    }
    widget.updateState(); // Trigger parent state update
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      height: MediaQuery.of(context).size.height - 20,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black, Colors.indigo.shade900],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.cyan.shade300.withOpacity(0.3),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      ),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: ListView(
          padding: const EdgeInsets.all(16),
          shrinkWrap: true,
          children: widget.textures.map((texture) {
            bool isSelected = _localSelectedSurface == texture;
            return GestureDetector(
              onTap: () => _handleTextureTap(texture), // Use local handler
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isSelected
                        ? [Colors.cyan.shade600, Colors.purple.shade700]
                        : [Colors.black87, Colors.indigo.shade800],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected ? Colors.cyanAccent.withOpacity(0.9) : Colors.cyan.shade300.withOpacity(0.3),
                    width: isSelected ? 3 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: isSelected ? Colors.cyanAccent.withOpacity(0.5) : Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      spreadRadius: isSelected ? 3 : 1,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Stack(
                          children: [
                            Image.asset(
                              texture,
                              width: 90,
                              height: 90,
                              fit: BoxFit.cover,
                            ),
                            if (isSelected)
                              Container(
                                width: 90,
                                height: 90,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  gradient: RadialGradient(
                                    colors: [Colors.cyanAccent.withOpacity(0.4), Colors.transparent],
                                    radius: 0.8,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          texture
                              .replaceFirst('assets/', '')
                              .split('.')[0]
                              .replaceAll('_', ' ')
                              .split(' ')[1]
                              .toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.cyanAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            fontFamily: 'Montserrat',
                          ),
                        ),
                      ),
                      if (isSelected)
                        const Icon(
                          Icons.check_circle,
                          color: Colors.cyanAccent,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}