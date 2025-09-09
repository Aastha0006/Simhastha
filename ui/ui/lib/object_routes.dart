import 'package:astra_ui/astra_ui.dart';

import 'app/features/badges/add_config.dart';
import 'app/features/badges/details_config.dart';
import 'app/features/badges/edit_config.dart';
import 'app/features/badges/list_config.dart';
import 'app/features/location/add_config.dart';
import 'app/features/location/details_config.dart';
import 'app/features/location/edit_config.dart';
import 'app/features/location/list_config.dart';
import 'app/features/parking/add_config.dart';
import 'app/features/parking/details_config.dart';
import 'app/features/parking/edit_config.dart';
import 'app/features/parking/list_config.dart';
import 'app/features/parking_area/add_config.dart';
import 'app/features/parking_area/details_config.dart';
import 'app/features/parking_area/edit_config.dart';
import 'app/features/parking_area/list_config.dart';
import 'app/features/timetable/add_config.dart';
import 'app/features/timetable/details_config.dart';
import 'app/features/timetable/edit_config.dart';
import 'app/features/timetable/list_config.dart';
import 'app/features/user/add_config.dart';
import 'app/features/user/details_config.dart';
import 'app/features/user/edit_config.dart';
import 'app/features/user/list_config.dart';

final objectRoutes = [
  ObjectRoutesConfig(
    name: 'user',
    addConfig: userAddConfig,
    detailsConfig: userDetailsConfig,
    editConfig: userEditConfig,
    listConfig: userListConfig,
  ),

  ObjectRoutesConfig(
    name: 'location',
    addConfig: locationAddConfig,
    detailsConfig: locationDetailsConfig,
    editConfig: locationEditConfig,
    listConfig: locationListConfig,
  ),

  ObjectRoutesConfig(
    name: 'badges',
    addConfig: badgesAddConfig,
    detailsConfig: badgesDetailsConfig,
    editConfig: badgesEditConfig,
    listConfig: badgesListConfig,
  ),

  ObjectRoutesConfig(
    name: 'timetable',
    addConfig: timetableAddConfig,
    detailsConfig: timetableDetailsConfig,
    editConfig: timetableEditConfig,
    listConfig: timetableListConfig,
  ),

  ObjectRoutesConfig(
    name: 'parking',
    addConfig: parkingAddConfig,
    detailsConfig: parkingDetailsConfig,
    editConfig: parkingEditConfig,
    listConfig: parkingListConfig,
  ),

  ObjectRoutesConfig(
    name: 'parkingArea',
    addConfig: parkingAreaAddConfig,
    detailsConfig: parkingAreaDetailsConfig,
    editConfig: parkingAreaEditConfig,
    listConfig: parkingAreaListConfig,
  ),
];
