import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

extension Modifier
    on ListPageConfig<ParkingAreaListResponse, ParkingArea, ParkingAreaSort> {
  ListPageConfig<ParkingAreaListResponse, ParkingArea, ParkingAreaSort>
  get modified {
    return this;
  }
}
