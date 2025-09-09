import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import '../parking/list_config.dart';
import 'details_config.m.dart';
import 'routes.dart';

final DetailsPageConfig<ParkingAreaReadResponse>
parkingAreaDetailsConfig = DetailsPageConfig<ParkingAreaReadResponse>(
  id: '',
  header: 'ParkingArea',
  getData: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .parkingArea
        .parkingAreaRead(IdMessage(id: r.config.id));
    return response;
  }),
  onEditClicked: Fn((r) => ParkingAreaEditRoute(r.config.id).push(r.context!)),
  onDeleteClicked: Fn((r) async {
    final client = r.ref!.read(simhasthaPrototypeClientProvider);
    await client.parkingArea.parkingAreaDelete(IdMessage(id: r.config.id));
    return r.config.id;
  }),
  multiColumnConfig: MultiColumnItem<ParkingAreaReadResponse, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: ParkingAreaReadResponse()),
    card: true,
    value: Fn((r) => r.model),
    readOnly: true,
    fields: [
      MultiColumnItem<ParkingAreaReadResponse, String?>(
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
      MultiColumnItem<ParkingAreaReadResponse, List<Parking>?>(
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
        readOnly: true,
        fields: [],
      ),
    ],
  ),
).modified;
