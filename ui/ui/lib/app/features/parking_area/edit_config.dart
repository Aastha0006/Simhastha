import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

import '../../simhastha_prototype_client.dart';
import '../parking/list_config.dart';
import 'edit_config.m.dart';

final parkingAreaEditConfig = EditPageConfig<ParkingAreaUpdateReadResponse>(
  id: '',
  header: 'ParkingArea',
  getData: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .parkingArea
        .parkingAreaUpdateRead(IdMessage(id: r.config.id));
    return response;
  }),
  onEditClicked: Fn((r) async {
    return await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .parkingArea
        .parkingAreaUpdate(
          ParkingAreaUpdateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        )
        .then((p) => p.id);
  }),
  onDeleteClicked: Fn((r) async {
    final client = r.ref!.read(simhasthaPrototypeClientProvider);
    await client.parkingArea.parkingAreaDelete(IdMessage(id: r.config.id));
    return r.config.id;
  }),
  multiColumnConfig: MultiColumnItem<ParkingAreaUpdateReadResponse, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(
      defaultProto: ParkingAreaUpdateReadResponse(),
    ),
    card: true,
    value: Fn((r) => r.model),
    fields: [
      MultiColumnItem<ParkingAreaUpdateReadResponse, String?>(
        key: 'id',
        header: 'Id',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasId()),
        value: Fn((r) => r.model?.id),
        fields: [],
      ),
      MultiColumnItem<ParkingAreaUpdateReadResponse, List<Parking>?>(
        key: 'parking',
        header: 'Parking',
        multi: true,
        nullable: false,
        type: FieldItemType.objectType(config: Fn0(() => parkingListConfig)),
        value: Fn(
          (r) => r.model?.parking
              .map((parking) => Parking(id: parking.id, name: parking.name))
              .toList(),
        ),
        stringValue: Fn(
          (r) => r.item.value?.call(r)?.map((e) => e.name).join(','),
        ),
        fields: [],
      ),
    ],
  ),
).modified;
