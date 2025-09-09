import 'dart:async';

import 'package:astra_ui/astra_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'features/badges/routes.dart';
import 'features/location/routes.dart';
import 'features/parking/routes.dart';
import 'features/parking_area/routes.dart';
import 'features/report/routes.dart';
import 'features/timetable/routes.dart';
import 'features/user/routes.dart';
import 'nav_items.dart';

part 'routes.g.dart';

@TypedStatefulShellRoute<RootShellRoute>(
  branches: <TypedStatefulShellBranch<StatefulShellBranchData>>[
    userRoutes,
    locationRoutes,
    reportRoutes,
    badgesRoutes,
    timetableRoutes,
    parkingRoutes,
    parkingAreaRoutes,
    ...commonNavBranches,
    ...commonNonNavBranches,
  ],
)
class RootShellRoute extends StatefulShellRouteData {
  const RootShellRoute();
  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) {
    return RootShell(
      navigationShell: navigationShell,
      navDestinations: navItems,
    );
  }
}
