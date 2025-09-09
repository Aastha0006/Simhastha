import 'package:astra_server/astra_server.dart';
import 'package:grpc/grpc.dart';

import 'src/services/services.dart';

final userService = UserService();
final locationService = LocationService();
final reportService = ReportService();
final badgesService = BadgesService();
final timetableService = TimetableService();
final parkingService = ParkingService();
final parkingAreaService = ParkingAreaService();
final services = <Service>[
  userService,
  locationService,
  reportService,
  badgesService,
  timetableService,
  parkingService,
  parkingAreaService,
  ...commonServices
];
