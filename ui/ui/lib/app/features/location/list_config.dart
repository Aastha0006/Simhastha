import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:protobuf/protobuf.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'list_config.m.dart';
import 'routes.dart';

final ListPageConfig<LocationListResponse, Location, LocationSort>
locationListConfig =
    ListPageConfig<LocationListResponse, Location, LocationSort>(
      key: 'location',
      header: 'Location',
      sortOptions: LocationSort.values,
      columns: [
        MultiColumnItem<Location, ProtobufEnum?>(
          key: 'type',
          header: 'Type',
          multi: false,
          nullable: false,
          type: const FieldItemType.enumType(values: Type.values),
          hasValue: Fn((r) => r.model?.hasType()),
          value: Fn((r) => r.model?.type),
          fields: [],
        ),
        MultiColumnItem<Location, String?>(
          key: 'name',
          header: 'Name',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasName()),
          value: Fn((r) => r.model?.name),
          fields: [],
        ),
        MultiColumnItem<Location, String?>(
          key: 'address',
          header: 'Address',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasAddress()),
          value: Fn((r) => r.model?.address),
          fields: [],
        ),
        MultiColumnItem<Location, String?>(
          key: 'contact',
          header: 'Contact',
          multi: false,
          nullable: true,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasContact()),
          value: Fn((r) => r.model?.contact),
          fields: [],
        ),
        MultiColumnItem<Location, String?>(
          key: 'description',
          header: 'Description',
          multi: false,
          nullable: true,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasDescription()),
          value: Fn((r) => r.model?.description),
          fields: [],
        ),
        MultiColumnItem<Location, String?>(
          key: 'incharge',
          header: 'Incharge',
          multi: false,
          nullable: true,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasIncharge()),
          value: Fn((r) => r.model?.incharge),
          fields: [],
        ),
      ],
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .location
            .locationList(
              LocationListRequest(
                filters: LocationFilters()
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
        type: FieldItemType.objectType(defaultProto: LocationFilters()),
        card: true,
        value: Fn((r) => r.model as dynamic),
        maxColumns: 1,
        fields: [
          MultiColumnItem<Map<String, dynamic>, List<ProtobufEnum>?>(
            key: 'typeIn',
            header: 'Type In',
            multi: true,
            nullable: false,
            type: const FieldItemType.enumType(values: Type.values),
            value: Fn((r) => r.model?['typeIn'] as List<ProtobufEnum>?),
            fields: [],
          ),
        ],
      ),
      onAddClicked: Fn((r) => LocationAddRoute().push(r.context!)),
      onRowClicked: Fn(
        (r) => LocationDetailsRoute(r.model!.id).push(r.context!),
      ),
    ).modified;
