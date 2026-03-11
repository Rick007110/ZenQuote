import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../quote_model.dart';

class GlassmorphicSkin extends StatefulWidget {
  final Quote? quote;

  const GlassmorphicSkin({super.key, this.quote});

  @override
  State<GlassmorphicSkin> createState() => _GlassmorphicSkinState();
}

class _GlassmorphicSkinState extends State<GlassmorphicSkin>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFf0f2f9),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background animated blobs
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final double value = _controller.value;
              return Stack(
                fit: StackFit.expand,
                children: [
                  // Pink shape
                  Positioned(
                    top: -50 + (40 * value),
                    left: -40 + (40 * value),
                    child: Transform.scale(
                      scale: 1.0 + (0.1 * value),
                      child: Container(
                        width: 400,
                        height: 400,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              const Color(0xFFfbcfe8).withAlpha((0.7 * 255).round()),
                              const Color(0xFFf472b6).withAlpha((0.7 * 255).round()),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Lavender shape
                  Positioned(
                    bottom: -40 + (40 * (1 - value)),
                    right: -60 + (40 * (1 - value)),
                    child: Transform.scale(
                      scale: 1.0 + (0.1 * (1 - value)),
                      child: Container(
                        width: 500,
                        height: 500,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              const Color(0xFFddd6fe).withAlpha((0.7 * 255).round()),
                              const Color(0xFFa78bfa).withAlpha((0.7 * 255).round()),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Blue shape
                  Positioned(
                    top: 250 + (40 * math.sin(value * math.pi)),
                    right: 20 + (40 * math.cos(value * math.pi)),
                    child: Transform.scale(
                      scale: 1.0 + (0.1 * math.sin(value * math.pi)),
                      child: Container(
                        width: 350,
                        height: 350,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: RadialGradient(
                            colors: [
                              const Color(0xFFbae6fd).withAlpha((0.7 * 255).round()),
                              const Color(0xFF38bdf8).withAlpha((0.7 * 255).round()),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          // Blur filter over background shapes
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
              child: Container(color: Colors.transparent),
            ),
          ),

          // Main Content
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Glassmorphic Card
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: AspectRatio(
                    aspectRatio: 3 / 4,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(48),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 56),
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha((0.25 * 255).round()),
                            borderRadius: BorderRadius.circular(48),
                            border: Border.all(
                              color: Colors.white.withAlpha((0.4 * 255).round()),
                              width: 1,
                            ),
                          ),
                          child: widget.quote == null
                              ? const Center(
                                  child: CircularProgressIndicator(
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            '"\${widget.quote!.content}"',
                                            style: GoogleFonts.playfairDisplay(
                                              color: Colors.blueGrey.shade900,
                                              fontSize: 32, // md:text-4xl / text-3xl
                                              fontStyle: FontStyle.italic,
                                              height: 1.4,
                                              letterSpacing: -0.5,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                          const SizedBox(height: 40),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Container(
                                                height: 1,
                                                width: 32,
                                                color: Colors.blueGrey.withAlpha((0.3 * 255).round()),
                                              ),
                                              Padding(
                                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                                child: Text(
                                                  widget.quote!.author.toUpperCase(),
                                                  style: GoogleFonts.montserrat(
                                                    color: Colors.blueGrey.shade700,
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w600,
                                                    letterSpacing: 2.75, // 0.25em
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                height: 1,
                                                width: 32,
                                                color: Colors.blueGrey.withAlpha((0.3 * 255).round()),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Favorite Button inside card
                                    Container(
                                      width: 56,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white.withAlpha((0.3 * 255).round()),
                                        border: Border.all(
                                          color: Colors.white.withAlpha((0.4 * 255).round()),
                                          width: 1,
                                        ),
                                      ),
                                      child: IconButton(
                                        icon: const Icon(Icons.favorite_border),
                                        color: Colors.blueGrey.shade800,
                                        onPressed: () {},
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // Swipe Indicator Prompt
                Opacity(
                  opacity: 0.4,
                  child: Column(
                    children: [
                      Text(
                        'SWIPE FOR MORE',
                        style: GoogleFonts.montserrat(
                          color: Colors.blueGrey.shade700,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 3.0, // 0.3em
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        width: 1,
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.blueGrey.shade500,
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ],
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
