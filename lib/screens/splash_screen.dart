import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController floatController;
  late AnimationController starsController;
  late AnimationController logoController;

  late Animation<double> floating;
  late Animation<double> logoScale;

  @override
  void initState() {
    super.initState();

    floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    starsController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    floating = Tween<double>(
      begin: -10,
      end: 10,
    ).animate(
      CurvedAnimation(
        parent: floatController,
        curve: Curves.easeInOut,
      ),
    );

    logoScale = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: logoController,
        curve: Curves.elasticOut,
      ),
    );

    logoController.forward();

    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );
    });
  }

  @override
  void dispose() {
    floatController.dispose();
    starsController.dispose();
    logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([
          floatController,
          starsController,
        ]),
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xff14002E),
                  Color(0xff35115C),
                  Color(0xff6A1B9A),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Stack(
              children: [

                /// Stars
                ...List.generate(40, (index) {
                  Random random = Random(index);

                  return Positioned(
                    left: random.nextDouble() * size.width,
                    top: random.nextDouble() * size.height * .7,
                    child: Opacity(
                      opacity: 0.3 +
                          0.7 *
                              ((sin(starsController.value * pi * 2 + index) +
                                  1) /
                                  2),
                      child: Container(
                        width: 3,
                        height: 3,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  );
                }),

                /// Moon
                Positioned(
                  top: 70,
                  right: 40,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(.9),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withOpacity(.3),
                          blurRadius: 50,
                        )
                      ],
                    ),
                  ),
                ),

                /// Clouds
                Positioned(
                  bottom: 120,
                  left: 20 + floating.value,
                  child: Icon(
                    Icons.cloud,
                    size: 100,
                    color: Colors.white.withOpacity(.12),
                  ),
                ),

                Positioned(
                  top: 170,
                  right: 20 - floating.value,
                  child: Icon(
                    Icons.cloud,
                    size: 80,
                    color: Colors.white.withOpacity(.08),
                  ),
                ),

                /// Main Content
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      /// Logo
                      Transform.translate(
                        offset: Offset(0, floating.value),
                        child: ScaleTransition(
                          scale: logoScale,
                          child: Container(
                            width: 220,
                            height: 220,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.pinkAccent.withOpacity(.3),
                                  blurRadius: 60,
                                  spreadRadius: 5,
                                ),
                                BoxShadow(
                                  color: Colors.amber.withOpacity(.2),
                                  blurRadius: 80,
                                  spreadRadius: 15,
                                ),
                              ],
                            ),
                            child: Image.asset(
                              "assets/images/logo.png",
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// App Name
                      ScaleTransition(
                        scale: logoScale,
                        child: ShaderMask(
                          shaderCallback: (bounds) {
                            return const LinearGradient(
                              colors: [
                                Colors.amber,
                                Colors.white,
                                Colors.pinkAccent,
                              ],
                            ).createShader(bounds);
                          },
                          child: Text(
                            "PEBLO",
                            style: GoogleFonts.fredoka(
                              fontSize: 58,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 5,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        "STORY BUDDY",
                        style: GoogleFonts.nunito(
                          color: Colors.white70,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 4,
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// Glass Card
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 40),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 25,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(.1),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.white.withOpacity(.2),
                          ),
                        ),
                        child: Text(
                          "✨ Where Stories Come Alive ✨",
                          style: GoogleFonts.nunito(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                /// Loading Dots
                Positioned(
                  bottom: 60,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                          (index) {
                        double scale = 0.8 +
                            0.4 *
                                sin(
                                  starsController.value * 2 * pi + index,
                                );

                        return Padding(
                          padding: const EdgeInsets.all(5),
                          child: Transform.scale(
                            scale: scale.abs(),
                            child: Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: [
                                  Colors.amber,
                                  Colors.pinkAccent,
                                  Colors.deepPurpleAccent,
                                ][index],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}