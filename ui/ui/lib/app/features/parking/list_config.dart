import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:protobuf/protobuf.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'list_config.m.dart';
import 'routes.dart';

final ListPageConfig<ParkingListResponse, Parking, ParkingSort>
parkingListConfig = ListPageConfig<ParkingListResponse, Parking, ParkingSort>(
  key: 'parking',
  header: 'Parking',
  sortOptions: ParkingSort.values,
  columns: [
    MultiColumnItem<Parking, String?>(
      key: 'name',
      header: 'Name',
      multi: false,
      nullable: false,
      type: const FieldItemType.stringType(),
      hasValue: Fn((r) => r.model?.hasName()),
      value: Fn((r) => r.model?.name),
      fields: [],
    ),
    MultiColumnItem<Parking, String?>(
      key: 'location',
      header: 'Location',
      multi: false,
      nullable: false,
      type: const FieldItemType.stringType(),
      hasValue: Fn((r) => r.model?.hasLocation()),
      value: Fn((r) => r.model?.location),
      fields: [],
    ),
    MultiColumnItem<Parking, int?>(
      key: 'totalSlots',
      header: 'Total Slots',
      multi: false,
      nullable: false,
      type: const FieldItemType.intType(),
      hasValue: Fn((r) => r.model?.hasTotalSlots()),
      value: Fn((r) => r.model?.totalSlots),
      fields: [],
    ),
    MultiColumnItem<Parking, int?>(
      key: 'availableSlots',
      header: 'Available Slots',
      multi: false,
      nullable: false,
      type: const FieldItemType.intType(),
      hasValue: Fn((r) => r.model?.hasAvailableSlots()),
      value: Fn((r) => r.model?.availableSlots),
      fields: [],
    ),
    MultiColumnItem<Parking, int?>(
      key: 'occupiedSlots',
      header: 'Occupied Slots',
      multi: false,
      nullable: false,
      type: const FieldItemType.intType(),
      hasValue: Fn((r) => r.model?.hasOccupiedSlots()),
      value: Fn((r) => r.model?.occupiedSlots),
      fields: [],
    ),
    MultiColumnItem<Parking, ProtobufEnum?>(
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
  getData: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .parking
        .parkingList(
          ParkingListRequest(
            filters: ParkingFilters()
              ..mergeFromProto3Json(
                r.formData!.filters,
                ignoreUnknownFields: true,
              ),
            sort: r.formData!.sort,
            cursor: r.formData!.cursor,
            search: r.formData!.search,
            limit: r.formData!.limit,
          ),
        );
    return (
      cursor: response.cursor,
      data: response,
      items: response.items.lock,
    );
  }),
  filters: MultiColumnItem<Map<String, dynamic>, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: ParkingFilters()),
    card: true,
    value: Fn((r) => r.model as dynamic),
    maxColumns: 1,
    fields: [],
  ),
  onAddClicked: Fn((r) => ParkingAddRoute().push(r.context!)),
  onRowClicked: Fn((r) => ParkingDetailsRoute(r.model!.id).push(r.context!)),
).modified;
