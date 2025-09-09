import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../simhastha_prototype_client.dart';
import 'edit_config.m.dart';

final parkingEditConfig = EditPageConfig<ParkingUpdateReadResponse>(
  id: '',
  header: 'Parking',
  getData: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .parking
        .parkingUpdateRead(IdMessage(id: r.config.id));
    return response;
  }),
  onEditClicked: Fn((r) async {
    return await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .parking
        .parkingUpdate(
          ParkingUpdateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        )
        .then((p) => p.id);
  }),
  onDeleteClicked: Fn((r) async {
    final client = r.ref!.read(simhasthaPrototypeClientProvider);
    await client.parking.parkingDelete(IdMessage(id: r.config.id));
    return r.config.id;
  }),
  multiColumnConfig: MultiColumnItem<ParkingUpdateReadResponse, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: ParkingUpdateReadResponse()),
    card: true,
    value: Fn((r) => r.model),
    fields: [
      MultiColumnItem<ParkingUpdateReadResponse, String?>(
        key: 'id',
        header: 'Id',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasId()),
        value: Fn((r) => r.model?.id),
        fields: [],
      ),
      MultiColumnItem<ParkingUpdateReadResponse, String?>(
        key: 'name',
        header: 'Name',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasName()),
        value: Fn((r) => r.model?.name),
        fields: [],
      ),
      MultiColumnItem<ParkingUpdateReadResponse, String?>(
        key: 'location',
        header: 'Location',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasLocation()),
        value: Fn((r) => r.model?.location),
        fields: [],
      ),
      MultiColumnItem<ParkingUpdateReadResponse, int?>(
        key: 'totalSlots',
        header: 'Total Slots',
        multi: false,
        nullable: false,
        type: const FieldItemType.intType(),
        hasValue: Fn((r) => r.model?.hasTotalSlots()),
        value: Fn((r) => r.model?.totalSlots),
        fields: [],
      ),
      MultiColumnItem<ParkingUpdateReadResponse, int?>(
        key: 'availableSlots',
        header: 'Available Slots',
        multi: false,
        nullable: false,
        type: const FieldItemType.intType(),
        hasValue: Fn((r) => r.model?.hasAvailableSlots()),
        value: Fn((r) => r.model?.availableSlots),
        fields: [],
      ),
      MultiColumnItem<ParkingUpdateReadResponse, int?>(
        key: 'occupiedSlots',
        header: 'Occupied Slots',
        multi: false,
        nullable: false,
        type: const FieldItemType.intType(),
        hasValue: Fn((r) => r.model?.hasOccupiedSlots()),
        value: Fn((r) => r.model?.occupiedSlots),
        fields: [],
      ),
      MultiColumnItem<ParkingUpdateReadResponse, ProtobufEnum?>(
        key: 'type',
        header: 'Type',
        multi: false,
        nullable: false,
        type: const FieldItemType.enumType(values: SlotType.values),
        hasValue: Fn((r) => r.model?.hasType()),
        value: Fn((r) => r.model?.type),
        fields: [],
      ),
    ],
  ),
).modified;
