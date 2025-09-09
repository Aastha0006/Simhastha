import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

import '../../simhastha_prototype_client.dart';
import '../parking/list_config.dart';
import 'add_config.m.dart';

final parkingAreaAddConfig = AddPageConfig(
  key: 'parkingAreaAddConfig',
  header: 'ParkingArea',
  onAddClicked: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .parkingArea
        .parkingAreaCreate(
          ParkingAreaCreateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        );
    return response.id;
  }),
  multiColumnConfig: MultiColumnItem<dynamic, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: ParkingAreaCreateRequest()),
    card: true,
    fields: [
      MultiColumnItem<dynamic, List<Parking>?>(
        key: 'parking',
        header: 'Parking',
        multi: true,
        nullable: false,
        type: FieldItemType.objectType(config: Fn0(() => parkingListConfig)),
        fields: [],
      ),
    ],
  ),
).modified;
