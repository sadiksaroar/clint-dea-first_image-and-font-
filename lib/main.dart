
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(
  DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => const MyApp(),
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // iPhone base ratio
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          useInheritedMediaQuery: true,
          home: const SplashScreen(),
          builder: DevicePreview.appBuilder,
        );
      },
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// Background Image
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: 220.h,
            child: Image.asset(
              'assets/sadik.png', // replace with your asset
              fit: BoxFit.cover,
            ),
          ),

          /// Bottom Rounded Container
          Positioned(
            top: 270.h,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF4542EB), // purple-blue
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Heading
                      Text(
                        "LET’S GET\nTHINGS DONE.",
                        style: GoogleFonts.alfaSlabOne(
                          color: Colors.white,
                          fontSize: 28.sp,
                          height: 1.2,
                        ),
                      ),
                      SizedBox(height: 10.h),

                      /// Subtitle
                      Text(
                        "Your daily push to start - with real voice support.",
                        style: GoogleFonts.workSans(
                          color: const Color(0xFFC8CBD2),
                          fontSize: 15.sp,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(height: 40.h),

                      /// Get Started Button
                      SizedBox(
                        width: double.infinity,
                        height: 55.h,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFF8A00),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            "Get Started",
                            style: GoogleFonts.alfaSlabOne(
                              fontSize: 18.sp,
                              color: const Color(0xFF011F54),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 20.h),

                      /// Have an Account Button
                      SizedBox(
                        width: double.infinity,
                        height: 55.h,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.white, width: 2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                          ),
                          onPressed: () {},
                          child: Text(
                            "Have an account?",
                            style: GoogleFonts.alfaSlabOne(
                              fontSize: 16.sp,
                              color: const Color(0xFFFFFEF8),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          /// Logo on Top Center
          Positioned(
            top: 20.h,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/logo.png', // your logo
                height: 80.h,
                width: 140.w,
              ),
            ),
          ),
        ],
      ),
    );
  }
}





/*
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(
  DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => MyApp(),
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // iPhone screen ratio
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const SplashScreen(),
        );
      },
    );
  }
}
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image - Adjusted to add margin to control positioning
          Positioned(
            top: 0, // Move the image to the top or adjust as needed
            left: 0,
            right: 0,
            bottom: 260.h, // Move image a little up from the bottom to avoid overlap with the bottom content
            child: Image.asset(
              'assets/sadik.png', // Replace with your image
              fit: BoxFit.cover,
            ),
          ),

          // Bottom Rounded Container
          Positioned(
            top: 350.h,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF4542EB), // purple-blue color
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 30.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "LET’S GET\nTHINGS DONE.",
                      style: GoogleFonts.alfaSlabOne(
                        color: Colors.white,
                        fontSize: 28.sp,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      "Your daily push to start - with real voice support.",
                      style: GoogleFonts.workSans(
                        color: Color(0xFFC8CBD2),
                        fontSize: 17,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    SizedBox(height: 40.h),

                    // Get Started Button
                    SizedBox(
                      width: double.infinity,
                      height: 55.h,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF8A00),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        onPressed: () {},
                        child: Text(
                          "Get Started",
                          style: GoogleFonts.alfaSlabOne(
                            fontSize: 18.sp,
                            color: Color(0xFF011F54),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 20.h),

                    // Have an account Button (Outlined)
                    SizedBox(
                      width: double.infinity,
                      height: 55.h,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.white, width: 2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                        onPressed: () {},
                        child: Text(
                          "Have an account?",
                          style: GoogleFonts.alfaSlabOne(
                            fontSize: 16,
                            color: Color(0xFFFFFEF8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // NOWLII logo text (top center)

          Positioned(
            top: 50.h,
            left: 0,
            right: 0,
            child: Center(
              child: Image.asset(
                'assets/logo.png', // Replace with the actual path to your logo image
                height: 100, // You can adjust the height as needed
                width: 180,  // You can adjust the width as needed
              ),
            ),
          ),
        ],
      ),
    );
  }
}

*/


/*

import 'package:flutter/material.dart';

void main() {
  runApp(const ProgressApp());
}

class ProgressApp extends StatelessWidget {
  const ProgressApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProgressLineScreen(),
    );
  }
}

class ProgressLineScreen extends StatefulWidget {
  const ProgressLineScreen({super.key});

  @override
  State<ProgressLineScreen> createState() => _ProgressLineScreenState();
}

class _ProgressLineScreenState extends State<ProgressLineScreen> {
  double progressValue = 0.0;

  void increaseProgress() {
    setState(() {
      progressValue += 0.1;
      if (progressValue > 1.0) {
        progressValue = 0.0; // reset when complete
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final percent = (progressValue * 100).toStringAsFixed(0);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Animated Progress Line",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Progress Bar with Animation
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progressValue),
                duration: const Duration(milliseconds: 500),
                builder: (context, value, _) => Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    Container(
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    Container(
                      height: 20,
                      width: MediaQuery.of(context).size.width * value * 0.8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: const LinearGradient(
                          colors: [Colors.blueAccent, Colors.lightBlue],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          "$percent%",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: increaseProgress,
                icon: const Icon(Icons.trending_up),
                label: const Text("Increase Progress"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  textStyle: const TextStyle(fontSize: 16),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Progress: ${(progressValue * 100).toStringAsFixed(1)}%",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}*/
