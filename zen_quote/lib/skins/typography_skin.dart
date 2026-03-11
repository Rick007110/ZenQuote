import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../quote_model.dart';

class TypographySkin extends StatelessWidget {
  final Quote? quote;

  const TypographySkin({super.key, this.quote});

  @override
  Widget build(BuildContext context) {
    const charcoal = Color(0xFF121212);
    const electricLime = Color(0xFFCCFF00);

    return Scaffold(
      backgroundColor: charcoal,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'ZENQUOTE',
                style: GoogleFonts.poppins(
                  color: Colors.white.withAlpha((0.4 * 255).round()),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3.6,
                ),
              ),

              // Main Content
              Expanded(
                child: quote == null
                    ? const Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(electricLime),
                        ),
                      )
                    : Align(
                        alignment: Alignment.centerLeft,
                        child: SingleChildScrollView(
                          child: Builder(
                            builder: (context) {
                              final words = quote!.content.split(' ');
                              final double fontSize = words.length < 10
                                  ? 80.0
                                  : (words.length < 20 ? 60.0 : 40.0);

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  RichText(
                                    text: TextSpan(
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w900,
                                        height: 0.9,
                                        letterSpacing: fontSize * -0.05,
                                      ),
                                      children: words.asMap().entries.map((entry) {
                                        final index = entry.key;
                                        final word = entry.value;
                                        final isAccent = index % 2 != 0;

                                        // Put newlines for very short quotes, spaces for longer ones
                                        final String separator = words.length <= 6 ? '\n' : ' ';
                                        final String w = word.toUpperCase();
                                        final String sep = index == words.length - 1 ? '' : separator;
                                        final String combined = w + sep;

                                        return TextSpan(
                                          text: combined,
                                          style: TextStyle(
                                            color: isAccent ? electricLime : Colors.white,
                                            fontSize: fontSize,
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                  const SizedBox(height: 48),
                                  Text(
                                    '— \${quote!.author}'.toUpperCase(),
                                    style: GoogleFonts.poppins(
                                      color: Colors.white.withAlpha((0.3 * 255).round()),
                                      fontSize: 14,
                                      letterSpacing: 2.8,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
              ),

              // Footer Navigation
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(
                      Icons.ios_share,
                      color: Colors.white.withAlpha((0.6 * 255).round()),
                      size: 32,
                    ),
                    padding: const EdgeInsets.all(16),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
