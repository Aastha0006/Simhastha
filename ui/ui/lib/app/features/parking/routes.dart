import 'package:astra_ui/astra_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'add_config.dart';
import 'details_config.dart';
import 'edit_config.dart';
import 'list_config.dart';

const parkingRoutes = TypedStatefulShellBranch<ParkingBranchData>(
  routes: [
    TypedGoRoute<ParkingListRoute>(path: '/parking'),
    TypedGoRoute<ParkingAddRoute>(path: '/parking/add'),
    TypedGoRoute<ParkingDetailsRoute>(path: '/parking/detail/:id'),
    TypedGoRoute<ParkingEditRoute>(path: '/parking/update/:id'),
  ],
);

class ParkingBranchData extends StatefulShellBranchData {}

class ParkingAddRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, AddPage(config: parkingAddConfig));
  }
}

class ParkingDetailsRoute extends GoRouteData {
  final String id;
  ParkingDetailsRoute(this.id);
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      DetailsPage(config: parkingDetailsConfig.copyWith(id: id)),
    );
  }
}

class ParkingEditRoute extends GoRouteData {
  final String id;
  ParkingEditRoute(this.id);
  @override
  Page buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      EditPage(config: parkingEditConfig.copyWith(id: id)),
    );
  }
}

class ParkingListRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, ListPage(config: parkingListConfig));
  }
}
