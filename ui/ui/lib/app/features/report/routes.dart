import 'package:astra_ui/astra_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'add_config.dart';
import 'details_config.dart';
import 'edit_config.dart';
import 'list_config.dart';

const reportRoutes = TypedStatefulShellBranch<ReportBranchData>(
  routes: [
    TypedGoRoute<ReportListRoute>(path: '/report'),
    TypedGoRoute<ReportAddRoute>(path: '/report/add'),
    TypedGoRoute<ReportDetailsRoute>(path: '/report/detail/:id'),
    TypedGoRoute<ReportEditRoute>(path: '/report/update/:id'),
  ],
);

class ReportBranchData extends StatefulShellBranchData {}

class ReportAddRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, AddPage(config: reportAddConfig));
  }
}

class ReportDetailsRoute extends GoRouteData {
  final String id;
  ReportDetailsRoute(this.id);
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      DetailsPage(config: reportDetailsConfig.copyWith(id: id)),
    );
  }
}

class ReportEditRoute extends GoRouteData {
  final String id;
  ReportEditRoute(this.id);
  @override
  Page buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      EditPage(config: reportEditConfig.copyWith(id: id)),
    );
  }
}

class ReportListRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, ListPage(config: reportListConfig));
  }
}
