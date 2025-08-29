// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class FlightInfoRow extends StatelessWidget {
//   const FlightInfoRow({super.key});

//   Widget cityInfo(String imagePath, String city, String date) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         ClipRRect(
//           borderRadius: BorderRadius.circular(4),
//           child: Image.asset(
//             imagePath,
//             width: 32,
//             height: 24,
//             fit: BoxFit.cover,
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           city,
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.w500,
//             fontSize: 16,
//             color: const Color(0xff2248B9),
//           ),
//         ),
//         Text(
//           date,
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.w400,
//             fontSize: 12,
//             color: const Color(0xff798096),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget flightPath() {
//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         Row(
//           mainAxisSize: MainAxisSize.min,
//           children: List.generate(
//             10,
//             (index) => const Text(
//               '-',
//               style: TextStyle(fontSize: 24, color: Colors.grey),
//             ),
//           ),
//         ),
//         Transform.rotate(
//           angle: -pi / -2, // fait regarder l'avion vers la droite
//           child: const Icon(
//             Icons.airplanemode_active,
//             color: Color(0xff2248B9),
//             size: 32,
//           ),
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         cityInfo('assets/images/dakar.png', 'Dakar, Sen', '22 Nov, 2024'),
//         flightPath(),
//         cityInfo('assets/images/france.png', 'Paris, France', '23 Nov, 2024'),
//       ],
//     );
//   }
// }
