import 'models/announcement.dart';

final mockAnnouncements = <Announcement>[
  Announcement(
    id: 'A-001',
    originCountry: 'Congo-Brazzaville',
    destinationCountry: 'France',
    maxWeightKg: 20,
    pricePerKg: 6.5,
    gp: 'GP-8452',
    status: ShipmentStatus.toPrepare,
    deliveredCount: 124,
    canceledCount: 3,
  ),
  Announcement(
    id: 'A-002',
    originCountry: 'France',
    destinationCountry: 'Côte d\'Ivoire',
    maxWeightKg: 15,
    pricePerKg: 7.0,
    gp: 'GP-5611',
    status: ShipmentStatus.inTransit,
    deliveredCount: 98,
    canceledCount: 7,
  ),
  Announcement(
    id: 'A-003',
    originCountry: 'Sénégal',
    destinationCountry: 'Maroc',
    maxWeightKg: 30,
    pricePerKg: 5.2,
    gp: 'GP-9930',
    status: ShipmentStatus.delivered,
    deliveredCount: 210,
    canceledCount: 5,
  ),
];
