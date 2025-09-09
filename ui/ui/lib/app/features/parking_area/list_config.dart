import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import '../parking/list_config.dart';
import 'list_config.m.dart';
import 'routes.dart';

final ListPageConfig<ParkingAreaListResponse, ParkingArea, ParkingAreaSort>
parkingAreaListConfig =
    ListPageConfig<ParkingAreaListResponse, ParkingArea, ParkingAreaSort>(
      key: 'parkingArea',
      header: 'Parking Area',
      sortOptions: ParkingAreaSort.values,
      columns: [
        MultiColumnItem<ParkingArea, List<Parking>?>(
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
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .parkingArea
            .parkingAreaList(
              ParkingAreaListRequest(
                filters: ParkingAreaFilters()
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
        type: FieldItemType.objectType(defaultProto: ParkingAreaFilters()),
        card: true,
        value: Fn((r) => r.model as dynamic),
        maxColumns: 1,
        fields: [],
      ),
      onAddClicked: Fn((r) => ParkingAreaAddRoute().push(r.context!)),
      onRowClicked: Fn(
        (r) => ParkingAreaDetailsRoute(r.model!.id).push(r.context!),
      ),
    ).modified;
