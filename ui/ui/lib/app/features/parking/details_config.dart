import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'details_config.m.dart';
import 'routes.dart';

final DetailsPageConfig<ParkingReadResponse> parkingDetailsConfig =
    DetailsPageConfig<ParkingReadResponse>(
      id: '',
      header: 'Parking',
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .parking
            .parkingRead(IdMessage(id: r.config.id));
        return response;
      }),
      onEditClicked: Fn((r) => ParkingEditRoute(r.config.id).push(r.context!)),
      onDeleteClicked: Fn((r) async {
        final client = r.ref!.read(simhasthaPrototypeClientProvider);
        await client.parking.parkingDelete(IdMessage(id: r.config.id));
        return r.config.id;
      }),
      multiColumnConfig: MultiColumnItem<ParkingReadResponse, dynamic>(
        key: '',
        header: 'Basic Details',
        multi: false,
        nullable: false,
        type: FieldItemType.objectType(defaultProto: ParkingReadResponse()),
        card: true,
        value: Fn((r) => r.model),
        readOnly: true,
        fields: [
          MultiColumnItem<ParkingReadResponse, String?>(
            key: 'id',
            header: 'Id',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasId()),
            value: Fn((r) => r.model?.id),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ParkingReadResponse, String?>(
            key: 'name',
            header: 'Name',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasName()),
            value: Fn((r) => r.model?.name),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ParkingReadResponse, String?>(
            key: 'location',
            header: 'Location',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasLocation()),
            value: Fn((r) => r.model?.location),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ParkingReadResponse, int?>(
            key: 'totalSlots',
            header: 'Total Slots',
            multi: false,
            nullable: false,
            type: const FieldItemType.intType(),
            hasValue: Fn((r) => r.model?.hasTotalSlots()),
            value: Fn((r) => r.model?.totalSlots),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ParkingReadResponse, int?>(
            key: 'availableSlots',
            header: 'Available Slots',
            multi: false,
            nullable: false,
            type: const FieldItemType.intType(),
            hasValue: Fn((r) => r.model?.hasAvailableSlots()),
            value: Fn((r) => r.model?.availableSlots),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ParkingReadResponse, int?>(
            key: 'occupiedSlots',
            header: 'Occupied Slots',
            multi: false,
            nullable: false,
            type: const FieldItemType.intType(),
            hasValue: Fn((r) => r.model?.hasOccupiedSlots()),
            value: Fn((r) => r.model?.occupiedSlots),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ParkingReadResponse, ProtobufEnum?>(
            key: 'type',
            header: 'Type',
            multi: false,
            nullable: false,
            type: const FieldItemType.enumType(values: SlotType.values),
            hasValue: Fn((r) => r.model?.hasType()),
            value: Fn((r) => r.model?.type),
            readOnly: true,
            fields: [],
          ),
        ],
      ),
    ).modified;
