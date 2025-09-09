// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$rootShellRoute];

RouteBase get $rootShellRoute => StatefulShellRouteData.$route(
  factory: $RootShellRouteExtension._fromState,
  branches: [
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/user',

          factory: $UserListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/user/add',

          factory: $UserAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/user/detail/:id',

          factory: $UserDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/user/update/:id',

          factory: $UserEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/location',

          factory: $LocationListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/location/add',

          factory: $LocationAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/location/detail/:id',

          factory: $LocationDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/location/update/:id',

          factory: $LocationEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/report',

          factory: $ReportListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/report/add',

          factory: $ReportAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/report/detail/:id',

          factory: $ReportDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/report/update/:id',

          factory: $ReportEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/badges',

          factory: $BadgesListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/badges/add',

          factory: $BadgesAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/badges/detail/:id',

          factory: $BadgesDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/badges/update/:id',

          factory: $BadgesEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/timetable',

          factory: $TimetableListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/timetable/add',

          factory: $TimetableAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/timetable/detail/:id',

          factory: $TimetableDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/timetable/update/:id',

          factory: $TimetableEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/parking',

          factory: $ParkingListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/parking/add',

          factory: $ParkingAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/parking/detail/:id',

          factory: $ParkingDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/parking/update/:id',

          factory: $ParkingEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/parkingArea',

          factory: $ParkingAreaListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/parkingArea/add',

          factory: $ParkingAreaAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/parkingArea/detail/:id',

          factory: $ParkingAreaDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/parkingArea/update/:id',

          factory: $ParkingAreaEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/tags',

          factory: $TagsListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/tags/add',

          factory: $TagsAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/tags/detail/:id',

          factory: $TagsDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/tags/update/:id',

          factory: $TagsEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/role',

          factory: $RoleListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/role/:parentId/add/permissions',

          factory: $RolePermissionsFieldAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/role/:parentId/list/permissions',

          factory: $RolePermissionsFieldListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/role/add',

          factory: $RoleAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/role/detail/:id',

          factory: $RoleDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/role/update/:id',

          factory: $RoleEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/alert',

          factory: $AlertListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/alert/add',

          factory: $AlertAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/alert/detail/:id',

          factory: $AlertDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/alert/update/:id',

          factory: $AlertEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/ticket',

          factory: $TicketListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/ticket/:parentId/add/messages',

          factory: $TicketMessagesFieldAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/ticket/:parentId/list/messages',

          factory: $TicketMessagesFieldListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/ticket/add',

          factory: $TicketAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/ticket/detail/:id',

          factory: $TicketDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/ticket/update/:id',

          factory: $TicketEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/auth',

          factory: $AuthListRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/authSession',

          factory: $AuthSessionListRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/permission',

          factory: $PermissionRedirectExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/permission/detail/:id',

          factory: $PermissionDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/permission/update/:id',

          factory: $PermissionEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/alertRule',

          factory: $AlertRuleListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/alertRule/add',

          factory: $AlertRuleAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/alertRule/detail/:id',

          factory: $AlertRuleDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/alertRule/update/:id',

          factory: $AlertRuleEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/escalationPolicy',

          factory: $EscalationPolicyListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/escalationPolicy/:parentId/add/escalations',

          factory:
              $EscalationPolicyEscalationsFieldAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/escalationPolicy/:parentId/list/escalations',

          factory:
              $EscalationPolicyEscalationsFieldListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/escalationPolicy/add',

          factory: $EscalationPolicyAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/escalationPolicy/detail/:id',

          factory: $EscalationPolicyDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/escalationPolicy/update/:id',

          factory: $EscalationPolicyEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/escalationPolicyEscalation',

          factory: $EscalationPolicyEscalationRedirectExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/escalationPolicyEscalation/detail/:id',

          factory: $EscalationPolicyEscalationDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/escalationPolicyEscalation/update/:id',

          factory: $EscalationPolicyEscalationEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/ticketMessage',

          factory: $TicketMessageRedirectExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/ticketMessage/detail/:id',

          factory: $TicketMessageDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/ticketMessage/update/:id',

          factory: $TicketMessageEditRouteExtension._fromState,
        ),
      ],
    ),
    StatefulShellBranchData.$branch(
      routes: [
        GoRouteData.$route(
          path: '/alertNotification',

          factory: $AlertNotificationListRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/alertNotification/add',

          factory: $AlertNotificationAddRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/alertNotification/detail/:id',

          factory: $AlertNotificationDetailsRouteExtension._fromState,
        ),
        GoRouteData.$route(
          path: '/alertNotification/update/:id',

          factory: $AlertNotificationEditRouteExtension._fromState,
        ),
      ],
    ),
  ],
);

extension $RootShellRouteExtension on RootShellRoute {
  static RootShellRoute _fromState(GoRouterState state) =>
      const RootShellRoute();
}

extension $UserListRouteExtension on UserListRoute {
  static UserListRoute _fromState(GoRouterState state) => UserListRoute();

  String get location => GoRouteData.$location('/user');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $UserAddRouteExtension on UserAddRoute {
  static UserAddRoute _fromState(GoRouterState state) => UserAddRoute();

  String get location => GoRouteData.$location('/user/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $UserDetailsRouteExtension on UserDetailsRoute {
  static UserDetailsRoute _fromState(GoRouterState state) =>
      UserDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/user/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $UserEditRouteExtension on UserEditRoute {
  static UserEditRoute _fromState(GoRouterState state) =>
      UserEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/user/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $LocationListRouteExtension on LocationListRoute {
  static LocationListRoute _fromState(GoRouterState state) =>
      LocationListRoute();

  String get location => GoRouteData.$location('/location');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $LocationAddRouteExtension on LocationAddRoute {
  static LocationAddRoute _fromState(GoRouterState state) => LocationAddRoute();

  String get location => GoRouteData.$location('/location/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $LocationDetailsRouteExtension on LocationDetailsRoute {
  static LocationDetailsRoute _fromState(GoRouterState state) =>
      LocationDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/location/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $LocationEditRouteExtension on LocationEditRoute {
  static LocationEditRoute _fromState(GoRouterState state) =>
      LocationEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/location/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ReportListRouteExtension on ReportListRoute {
  static ReportListRoute _fromState(GoRouterState state) => ReportListRoute();

  String get location => GoRouteData.$location('/report');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ReportAddRouteExtension on ReportAddRoute {
  static ReportAddRoute _fromState(GoRouterState state) => ReportAddRoute();

  String get location => GoRouteData.$location('/report/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ReportDetailsRouteExtension on ReportDetailsRoute {
  static ReportDetailsRoute _fromState(GoRouterState state) =>
      ReportDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/report/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ReportEditRouteExtension on ReportEditRoute {
  static ReportEditRoute _fromState(GoRouterState state) =>
      ReportEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/report/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $BadgesListRouteExtension on BadgesListRoute {
  static BadgesListRoute _fromState(GoRouterState state) => BadgesListRoute();

  String get location => GoRouteData.$location('/badges');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $BadgesAddRouteExtension on BadgesAddRoute {
  static BadgesAddRoute _fromState(GoRouterState state) => BadgesAddRoute();

  String get location => GoRouteData.$location('/badges/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $BadgesDetailsRouteExtension on BadgesDetailsRoute {
  static BadgesDetailsRoute _fromState(GoRouterState state) =>
      BadgesDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/badges/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $BadgesEditRouteExtension on BadgesEditRoute {
  static BadgesEditRoute _fromState(GoRouterState state) =>
      BadgesEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/badges/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TimetableListRouteExtension on TimetableListRoute {
  static TimetableListRoute _fromState(GoRouterState state) =>
      TimetableListRoute();

  String get location => GoRouteData.$location('/timetable');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TimetableAddRouteExtension on TimetableAddRoute {
  static TimetableAddRoute _fromState(GoRouterState state) =>
      TimetableAddRoute();

  String get location => GoRouteData.$location('/timetable/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TimetableDetailsRouteExtension on TimetableDetailsRoute {
  static TimetableDetailsRoute _fromState(GoRouterState state) =>
      TimetableDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/timetable/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TimetableEditRouteExtension on TimetableEditRoute {
  static TimetableEditRoute _fromState(GoRouterState state) =>
      TimetableEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/timetable/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ParkingListRouteExtension on ParkingListRoute {
  static ParkingListRoute _fromState(GoRouterState state) => ParkingListRoute();

  String get location => GoRouteData.$location('/parking');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ParkingAddRouteExtension on ParkingAddRoute {
  static ParkingAddRoute _fromState(GoRouterState state) => ParkingAddRoute();

  String get location => GoRouteData.$location('/parking/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ParkingDetailsRouteExtension on ParkingDetailsRoute {
  static ParkingDetailsRoute _fromState(GoRouterState state) =>
      ParkingDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/parking/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ParkingEditRouteExtension on ParkingEditRoute {
  static ParkingEditRoute _fromState(GoRouterState state) =>
      ParkingEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/parking/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ParkingAreaListRouteExtension on ParkingAreaListRoute {
  static ParkingAreaListRoute _fromState(GoRouterState state) =>
      ParkingAreaListRoute();

  String get location => GoRouteData.$location('/parkingArea');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ParkingAreaAddRouteExtension on ParkingAreaAddRoute {
  static ParkingAreaAddRoute _fromState(GoRouterState state) =>
      ParkingAreaAddRoute();

  String get location => GoRouteData.$location('/parkingArea/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ParkingAreaDetailsRouteExtension on ParkingAreaDetailsRoute {
  static ParkingAreaDetailsRoute _fromState(GoRouterState state) =>
      ParkingAreaDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/parkingArea/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $ParkingAreaEditRouteExtension on ParkingAreaEditRoute {
  static ParkingAreaEditRoute _fromState(GoRouterState state) =>
      ParkingAreaEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/parkingArea/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TagsListRouteExtension on TagsListRoute {
  static TagsListRoute _fromState(GoRouterState state) => TagsListRoute();

  String get location => GoRouteData.$location('/tags');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TagsAddRouteExtension on TagsAddRoute {
  static TagsAddRoute _fromState(GoRouterState state) => TagsAddRoute();

  String get location => GoRouteData.$location('/tags/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TagsDetailsRouteExtension on TagsDetailsRoute {
  static TagsDetailsRoute _fromState(GoRouterState state) =>
      TagsDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/tags/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TagsEditRouteExtension on TagsEditRoute {
  static TagsEditRoute _fromState(GoRouterState state) =>
      TagsEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/tags/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $RoleListRouteExtension on RoleListRoute {
  static RoleListRoute _fromState(GoRouterState state) => RoleListRoute();

  String get location => GoRouteData.$location('/role');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $RolePermissionsFieldAddRouteExtension
    on RolePermissionsFieldAddRoute {
  static RolePermissionsFieldAddRoute _fromState(GoRouterState state) =>
      RolePermissionsFieldAddRoute(state.pathParameters['parentId']!);

  String get location => GoRouteData.$location(
    '/role/${Uri.encodeComponent(parentId)}/add/permissions',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $RolePermissionsFieldListRouteExtension
    on RolePermissionsFieldListRoute {
  static RolePermissionsFieldListRoute _fromState(GoRouterState state) =>
      RolePermissionsFieldListRoute(state.pathParameters['parentId']!);

  String get location => GoRouteData.$location(
    '/role/${Uri.encodeComponent(parentId)}/list/permissions',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $RoleAddRouteExtension on RoleAddRoute {
  static RoleAddRoute _fromState(GoRouterState state) => RoleAddRoute();

  String get location => GoRouteData.$location('/role/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $RoleDetailsRouteExtension on RoleDetailsRoute {
  static RoleDetailsRoute _fromState(GoRouterState state) =>
      RoleDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/role/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $RoleEditRouteExtension on RoleEditRoute {
  static RoleEditRoute _fromState(GoRouterState state) =>
      RoleEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/role/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertListRouteExtension on AlertListRoute {
  static AlertListRoute _fromState(GoRouterState state) => AlertListRoute();

  String get location => GoRouteData.$location('/alert');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertAddRouteExtension on AlertAddRoute {
  static AlertAddRoute _fromState(GoRouterState state) => AlertAddRoute();

  String get location => GoRouteData.$location('/alert/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertDetailsRouteExtension on AlertDetailsRoute {
  static AlertDetailsRoute _fromState(GoRouterState state) =>
      AlertDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/alert/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertEditRouteExtension on AlertEditRoute {
  static AlertEditRoute _fromState(GoRouterState state) =>
      AlertEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/alert/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TicketListRouteExtension on TicketListRoute {
  static TicketListRoute _fromState(GoRouterState state) => TicketListRoute();

  String get location => GoRouteData.$location('/ticket');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TicketMessagesFieldAddRouteExtension on TicketMessagesFieldAddRoute {
  static TicketMessagesFieldAddRoute _fromState(GoRouterState state) =>
      TicketMessagesFieldAddRoute(state.pathParameters['parentId']!);

  String get location => GoRouteData.$location(
    '/ticket/${Uri.encodeComponent(parentId)}/add/messages',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TicketMessagesFieldListRouteExtension
    on TicketMessagesFieldListRoute {
  static TicketMessagesFieldListRoute _fromState(GoRouterState state) =>
      TicketMessagesFieldListRoute(state.pathParameters['parentId']!);

  String get location => GoRouteData.$location(
    '/ticket/${Uri.encodeComponent(parentId)}/list/messages',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TicketAddRouteExtension on TicketAddRoute {
  static TicketAddRoute _fromState(GoRouterState state) => TicketAddRoute();

  String get location => GoRouteData.$location('/ticket/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TicketDetailsRouteExtension on TicketDetailsRoute {
  static TicketDetailsRoute _fromState(GoRouterState state) =>
      TicketDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/ticket/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TicketEditRouteExtension on TicketEditRoute {
  static TicketEditRoute _fromState(GoRouterState state) =>
      TicketEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/ticket/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AuthListRouteExtension on AuthListRoute {
  static AuthListRoute _fromState(GoRouterState state) => AuthListRoute();

  String get location => GoRouteData.$location('/auth');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AuthSessionListRouteExtension on AuthSessionListRoute {
  static AuthSessionListRoute _fromState(GoRouterState state) =>
      AuthSessionListRoute();

  String get location => GoRouteData.$location('/authSession');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $PermissionRedirectExtension on PermissionRedirect {
  static PermissionRedirect _fromState(GoRouterState state) =>
      PermissionRedirect();

  String get location => GoRouteData.$location('/permission');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $PermissionDetailsRouteExtension on PermissionDetailsRoute {
  static PermissionDetailsRoute _fromState(GoRouterState state) =>
      PermissionDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/permission/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $PermissionEditRouteExtension on PermissionEditRoute {
  static PermissionEditRoute _fromState(GoRouterState state) =>
      PermissionEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/permission/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertRuleListRouteExtension on AlertRuleListRoute {
  static AlertRuleListRoute _fromState(GoRouterState state) =>
      AlertRuleListRoute();

  String get location => GoRouteData.$location('/alertRule');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertRuleAddRouteExtension on AlertRuleAddRoute {
  static AlertRuleAddRoute _fromState(GoRouterState state) =>
      AlertRuleAddRoute();

  String get location => GoRouteData.$location('/alertRule/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertRuleDetailsRouteExtension on AlertRuleDetailsRoute {
  static AlertRuleDetailsRoute _fromState(GoRouterState state) =>
      AlertRuleDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/alertRule/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertRuleEditRouteExtension on AlertRuleEditRoute {
  static AlertRuleEditRoute _fromState(GoRouterState state) =>
      AlertRuleEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/alertRule/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $EscalationPolicyListRouteExtension on EscalationPolicyListRoute {
  static EscalationPolicyListRoute _fromState(GoRouterState state) =>
      EscalationPolicyListRoute();

  String get location => GoRouteData.$location('/escalationPolicy');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $EscalationPolicyEscalationsFieldAddRouteExtension
    on EscalationPolicyEscalationsFieldAddRoute {
  static EscalationPolicyEscalationsFieldAddRoute _fromState(
    GoRouterState state,
  ) => EscalationPolicyEscalationsFieldAddRoute(
    state.pathParameters['parentId']!,
  );

  String get location => GoRouteData.$location(
    '/escalationPolicy/${Uri.encodeComponent(parentId)}/add/escalations',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $EscalationPolicyEscalationsFieldListRouteExtension
    on EscalationPolicyEscalationsFieldListRoute {
  static EscalationPolicyEscalationsFieldListRoute _fromState(
    GoRouterState state,
  ) => EscalationPolicyEscalationsFieldListRoute(
    state.pathParameters['parentId']!,
  );

  String get location => GoRouteData.$location(
    '/escalationPolicy/${Uri.encodeComponent(parentId)}/list/escalations',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $EscalationPolicyAddRouteExtension on EscalationPolicyAddRoute {
  static EscalationPolicyAddRoute _fromState(GoRouterState state) =>
      EscalationPolicyAddRoute();

  String get location => GoRouteData.$location('/escalationPolicy/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $EscalationPolicyDetailsRouteExtension
    on EscalationPolicyDetailsRoute {
  static EscalationPolicyDetailsRoute _fromState(GoRouterState state) =>
      EscalationPolicyDetailsRoute(state.pathParameters['id']!);

  String get location => GoRouteData.$location(
    '/escalationPolicy/detail/${Uri.encodeComponent(id)}',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $EscalationPolicyEditRouteExtension on EscalationPolicyEditRoute {
  static EscalationPolicyEditRoute _fromState(GoRouterState state) =>
      EscalationPolicyEditRoute(state.pathParameters['id']!);

  String get location => GoRouteData.$location(
    '/escalationPolicy/update/${Uri.encodeComponent(id)}',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $EscalationPolicyEscalationRedirectExtension
    on EscalationPolicyEscalationRedirect {
  static EscalationPolicyEscalationRedirect _fromState(GoRouterState state) =>
      EscalationPolicyEscalationRedirect();

  String get location => GoRouteData.$location('/escalationPolicyEscalation');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $EscalationPolicyEscalationDetailsRouteExtension
    on EscalationPolicyEscalationDetailsRoute {
  static EscalationPolicyEscalationDetailsRoute _fromState(
    GoRouterState state,
  ) => EscalationPolicyEscalationDetailsRoute(state.pathParameters['id']!);

  String get location => GoRouteData.$location(
    '/escalationPolicyEscalation/detail/${Uri.encodeComponent(id)}',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $EscalationPolicyEscalationEditRouteExtension
    on EscalationPolicyEscalationEditRoute {
  static EscalationPolicyEscalationEditRoute _fromState(GoRouterState state) =>
      EscalationPolicyEscalationEditRoute(state.pathParameters['id']!);

  String get location => GoRouteData.$location(
    '/escalationPolicyEscalation/update/${Uri.encodeComponent(id)}',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TicketMessageRedirectExtension on TicketMessageRedirect {
  static TicketMessageRedirect _fromState(GoRouterState state) =>
      TicketMessageRedirect();

  String get location => GoRouteData.$location('/ticketMessage');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TicketMessageDetailsRouteExtension on TicketMessageDetailsRoute {
  static TicketMessageDetailsRoute _fromState(GoRouterState state) =>
      TicketMessageDetailsRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/ticketMessage/detail/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $TicketMessageEditRouteExtension on TicketMessageEditRoute {
  static TicketMessageEditRoute _fromState(GoRouterState state) =>
      TicketMessageEditRoute(state.pathParameters['id']!);

  String get location =>
      GoRouteData.$location('/ticketMessage/update/${Uri.encodeComponent(id)}');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertNotificationListRouteExtension on AlertNotificationListRoute {
  static AlertNotificationListRoute _fromState(GoRouterState state) =>
      AlertNotificationListRoute();

  String get location => GoRouteData.$location('/alertNotification');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertNotificationAddRouteExtension on AlertNotificationAddRoute {
  static AlertNotificationAddRoute _fromState(GoRouterState state) =>
      AlertNotificationAddRoute();

  String get location => GoRouteData.$location('/alertNotification/add');

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertNotificationDetailsRouteExtension
    on AlertNotificationDetailsRoute {
  static AlertNotificationDetailsRoute _fromState(GoRouterState state) =>
      AlertNotificationDetailsRoute(state.pathParameters['id']!);

  String get location => GoRouteData.$location(
    '/alertNotification/detail/${Uri.encodeComponent(id)}',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}

extension $AlertNotificationEditRouteExtension on AlertNotificationEditRoute {
  static AlertNotificationEditRoute _fromState(GoRouterState state) =>
      AlertNotificationEditRoute(state.pathParameters['id']!);

  String get location => GoRouteData.$location(
    '/alertNotification/update/${Uri.encodeComponent(id)}',
  );

  void go(BuildContext context) => context.go(location);

  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  void replace(BuildContext context) => context.replace(location);
}
