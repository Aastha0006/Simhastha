import 'package:astra_ui/astra_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'add_config.dart';
import 'details_config.dart';
import 'edit_config.dart';
import 'list_config.dart';

const parkingAreaRoutes = TypedStatefulShellBranch<ParkingAreaBranchData>(
  routes: [
    TypedGoRoute<ParkingAreaListRoute>(path: '/parkingArea'),
    TypedGoRoute<ParkingAreaAddRoute>(path: '/parkingArea/add'),
    TypedGoRoute<ParkingAreaDetailsRoute>(path: '/parkingArea/detail/:id'),
    TypedGoRoute<ParkingAreaEditRoute>(path: '/parkingArea/update/:id'),
  ],
);

class ParkingAreaBranchData extends StatefulShellBranchData {}

class ParkingAreaAddRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      AddPage(config: parkingAreaAddConfig),
    );
  }
}

class ParkingAreaDetailsRoute extends GoRouteData {
  final String id;
  ParkingAreaDetailsRoute(this.id);
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      DetailsPage(config: parkingAreaDetailsConfig.copyWith(id: id)),
    );
  }
}

class ParkingAreaEditRoute extends GoRouteData {
  final String id;
  ParkingAreaEditRoute(this.id);
  @override
  Page buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      EditPage(config: parkingAreaEditConfig.copyWith(id: id)),
    );
  }
}

class ParkingAreaListRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      ListPage(config: parkingAreaListConfig),
    );
  }
}
