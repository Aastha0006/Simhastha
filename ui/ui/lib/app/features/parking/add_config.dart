import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../simhastha_prototype_client.dart';
import 'add_config.m.dart';

final parkingAddConfig = AddPageConfig(
  key: 'parkingAddConfig',
  header: 'Parking',
  onAddClicked: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .parking
        .parkingCreate(
          ParkingCreateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        );
    return response.id;
  }),
  multiColumnConfig: MultiColumnItem<dynamic, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: ParkingCreateRequest()),
    card: true,
    fields: [
      const MultiColumnItem<dynamic, String?>(
        key: 'name',
        header: 'Name',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'location',
        header: 'Location',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, int?>(
        key: 'totalSlots',
        header: 'Total Slots',
        multi: false,
        nullable: false,
        type: FieldItemType.intType(),
      ),
      const MultiColumnItem<dynamic, int?>(
        key: 'availableSlots',
        header: 'Available Slots',
        multi: false,
        nullable: false,
        type: FieldItemType.intType(),
      ),
      const MultiColumnItem<dynamic, int?>(
        key: 'occupiedSlots',
        header: 'Occupied Slots',
        multi: false,
        nullable: false,
        type: FieldItemType.intType(),
      ),
      const MultiColumnItem<dynamic, ProtobufEnum?>(
        key: 'type',
        header: 'Type',
        multi: false,
        nullable: false,
        type: FieldItemType.enumType(values: SlotType.values),
      ),
    ],
  ),
).modified;
