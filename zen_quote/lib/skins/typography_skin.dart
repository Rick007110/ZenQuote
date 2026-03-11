import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../quote_model.dart';

class TypographySkin extends StatelessWidget {
  final Quote? quote;

  const TypographySkin({super.key, this.quote});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (quote == null) {
              return const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              );
            }

            final words = quote!.content.split(' ');
            final firstThreeWords = words.take(3).join(' ');
            final remainingWords = words.skip(3).join(' ');

            // Calculate font size based on text length
            final double fontSize = quote!.content.length < 50 ? 80 : 40;

            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 48.0,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RichText(
                      text: TextSpan(
                        style: GoogleFonts.anton(
                          fontSize: fontSize,
                          height: 1.1,
                          letterSpacing: 2,
                        ),
                        children: [
                          TextSpan(
                            text: '\$firstThreeWords ',
                            style: const TextStyle(color: Colors.yellowAccent),
                          ),
                          TextSpan(
                            text: remainingWords,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      '- \${quote!.author}'.toUpperCase(),
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 4,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
