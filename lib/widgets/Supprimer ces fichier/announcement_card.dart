// import 'package:flutter/material.dart';
// import '../data/models/announcement.dart';

// class AnnouncementCard extends StatelessWidget {
//   final Announcement a;
//   final VoidCallback onTap;
//   const AnnouncementCard({super.key, required this.a, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//           side: BorderSide(color: Colors.grey.shade300)),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: onTap,
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('${a.originCountry} → ${a.destinationCountry}',
//                         style: const TextStyle(
//                             fontSize: 16, fontWeight: FontWeight.w700)),
//                     const SizedBox(height: 8),
//                     Text('Poids max: ${a.maxWeightKg.toStringAsFixed(0)} kg'),
//                     Text('Prix/kg: ${a.pricePerKg.toStringAsFixed(2)}'),
//                   ],
//                 ),
//               ),
//               const Icon(Icons.chevron_right),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
