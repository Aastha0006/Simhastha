import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'nav_items.m.dart';

final navItems = {
  "user": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.userShield),
    label: 'User',
  ),
  "location": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.mapLocationDot),
    label: 'Location',
  ),
  "report": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.add),
    label: 'Report',
  ),
  "badges": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.ribbon),
    label: 'Badges',
  ),
  "timetable": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.add),
    label: 'Timetable',
  ),
  "parking": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.squareParking),
    label: 'Parking',
  ),
  "parkingArea": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.add),
    label: 'Parking area',
  ),
  "tags": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.tags),
    label: 'Tags',
  ),
  "role": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.addressCard),
    label: 'Role',
  ),
  "alert": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.circleExclamation),
    label: 'Alert',
  ),
  "ticket": const NavigationDestination(
    icon: FaIcon(FontAwesomeIcons.ticket),
    label: 'Ticket',
  ),
}.lock.modified;
