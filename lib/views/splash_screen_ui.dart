import 'package:flutter_body_health_calculator_app/views/home_ui.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {

  @override
  void initState() {
    Future.delayed(
      Duration(seconds: 3),
      () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeUi())
        );
      }
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final widthBasedSize = constraints.maxWidth * 0.45;
            final heightBasedSize = constraints.maxHeight * 0.30;
            final logoSize = widthBasedSize < heightBasedSize
                ? widthBasedSize
                : heightBasedSize;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: logoSize,
                  height: logoSize,
                  fit: BoxFit.contain,
                ),
                SizedBox(height: logoSize * 0.12),
                Text(
                  'Body Health Calculator',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: logoSize * 0.15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: logoSize * 0.16),
                SizedBox(
                  width: logoSize * 0.24,
                  height: logoSize * 0.24,
                  child: CircularProgressIndicator(
                    strokeWidth: logoSize * 0.025,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}