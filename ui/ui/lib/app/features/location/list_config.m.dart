import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

extension Modifier
    on ListPageConfig<LocationListResponse, Location, LocationSort> {
  ListPageConfig<LocationListResponse, Location, LocationSort> get modified {
    return this;
  }
}
