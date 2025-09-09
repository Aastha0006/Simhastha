import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/material.dart';

extension Modifier on IMap<String, NavigationDestination> {
  IMap<String, NavigationDestination> get modified {
    return this;
  }
}
