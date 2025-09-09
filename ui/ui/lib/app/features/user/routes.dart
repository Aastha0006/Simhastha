import 'package:astra_ui/astra_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'add_config.dart';
import 'details_config.dart';
import 'edit_config.dart';
import 'list_config.dart';

const userRoutes = TypedStatefulShellBranch<UserBranchData>(
  routes: [
    TypedGoRoute<UserListRoute>(path: '/user'),
    TypedGoRoute<UserAddRoute>(path: '/user/add'),
    TypedGoRoute<UserDetailsRoute>(path: '/user/detail/:id'),
    TypedGoRoute<UserEditRoute>(path: '/user/update/:id'),
  ],
);

class UserBranchData extends StatefulShellBranchData {}

class UserAddRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, AddPage(config: userAddConfig));
  }
}

class UserDetailsRoute extends GoRouteData {
  final String id;
  UserDetailsRoute(this.id);
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      DetailsPage(config: userDetailsConfig.copyWith(id: id)),
    );
  }
}

class UserEditRoute extends GoRouteData {
  final String id;
  UserEditRoute(this.id);
  @override
  Page buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(
      context,
      state,
      EditPage(config: userEditConfig.copyWith(id: id)),
    );
  }
}

class UserListRoute extends GoRouteData {
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) {
    return buildChildPage(context, state, ListPage(config: userListConfig));
  }
}
