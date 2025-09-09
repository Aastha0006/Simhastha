import 'package:astra_ui/astra_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'add_config.dart';
import 'details_config.dart';
import 'edit_config.dart';
import 'list_config.dart';

const timetableRoutes = TypedStatefulShellBranch<TimetableBranchData>(
  routes: [
    TypedGoRoute<TimetableListRoute>(path: '/timetable'),
    TypedGoRoute<TimetableAddRoute>(path: '/timetable/add'),
    TypedGoRoute<TimetableDetailsRoute>(path: '/timetable/detail/:id'),
    TypedGoRoute<TimetableEditRoute>(path: '/timetable/update/:id'),
  ],
);

class TimetableBranchData extends StatefulShellBranchData {}

class TimetableAddRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, AddPage(config: timetableAddConfig));
  }
}

class TimetableDetailsRoute extends GoRouteData {
  final String id;
  TimetableDetailsRoute(this.id);
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      DetailsPage(config: timetableDetailsConfig.copyWith(id: id)),
    );
  }
}

class TimetableEditRoute extends GoRouteData {
  final String id;
  TimetableEditRoute(this.id);
  @override
  Page buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      EditPage(config: timetableEditConfig.copyWith(id: id)),
    );
  }
}

class TimetableListRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      ListPage(config: timetableListConfig),
    );
  }
}
