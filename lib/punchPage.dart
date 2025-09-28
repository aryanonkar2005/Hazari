import 'package:hazari/main.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PunchPage extends StatefulWidget {
  const PunchPage({super.key});

  @override
  State<PunchPage> createState() => _PunchPageState();
}

class _PunchPageState extends State<PunchPage> {
  late CameraController controller;

  @override
  void initState() {
    super.initState();
    controller = CameraController(cameras[1], ResolutionPreset.medium);
    controller.initialize().then((_) {
      if (!mounted) return;
      setState(() {});
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!controller.value.isInitialized) {
      return Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 8),
            alignment: Alignment.center,
            child: Text(
              "${DateTime.now().day} ${DateFormat.MMMM().format(DateTime.now())}",
              style: TextStyle(fontSize: 16),
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(child: CameraPreview(controller)),
                Positioned(
                  bottom: 30,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: FilledButton(
                      onPressed: () {},
                      child: Text('Punch in'),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 0)
        ],
      ),
    );
  }
}
