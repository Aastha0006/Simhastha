import 'package:astra_ui/astra_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'add_config.dart';
import 'details_config.dart';
import 'edit_config.dart';
import 'list_config.dart';

const locationRoutes = TypedStatefulShellBranch<LocationBranchData>(
  routes: [
    TypedGoRoute<LocationListRoute>(path: '/location'),
    TypedGoRoute<LocationAddRoute>(path: '/location/add'),
    TypedGoRoute<LocationDetailsRoute>(path: '/location/detail/:id'),
    TypedGoRoute<LocationEditRoute>(path: '/location/update/:id'),
  ],
);

class LocationBranchData extends StatefulShellBranchData {}

class LocationAddRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, AddPage(config: locationAddConfig));
  }
}

class LocationDetailsRoute extends GoRouteData {
  final String id;
  LocationDetailsRoute(this.id);
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      DetailsPage(config: locationDetailsConfig.copyWith(id: id)),
    );
  }
}

class LocationEditRoute extends GoRouteData {
  final String id;
  LocationEditRoute(this.id);
  @override
  Page buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      EditPage(config: locationEditConfig.copyWith(id: id)),
    );
  }
}

class LocationListRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, ListPage(config: locationListConfig));
  }
}
