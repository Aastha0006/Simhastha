import 'package:astra_ui/astra_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'add_config.dart';
import 'details_config.dart';
import 'edit_config.dart';
import 'list_config.dart';

const badgesRoutes = TypedStatefulShellBranch<BadgesBranchData>(
  routes: [
    TypedGoRoute<BadgesListRoute>(path: '/badges'),
    TypedGoRoute<BadgesAddRoute>(path: '/badges/add'),
    TypedGoRoute<BadgesDetailsRoute>(path: '/badges/detail/:id'),
    TypedGoRoute<BadgesEditRoute>(path: '/badges/update/:id'),
  ],
);

class BadgesBranchData extends StatefulShellBranchData {}

class BadgesAddRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, AddPage(config: badgesAddConfig));
  }
}

class BadgesDetailsRoute extends GoRouteData {
  final String id;
  BadgesDetailsRoute(this.id);
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      DetailsPage(config: badgesDetailsConfig.copyWith(id: id)),
    );
  }
}

class BadgesEditRoute extends GoRouteData {
  final String id;
  BadgesEditRoute(this.id);
  @override
  Page buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      EditPage(config: badgesEditConfig.copyWith(id: id)),
    );
  }
}

class BadgesListRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, ListPage(config: badgesListConfig));
  }
}
