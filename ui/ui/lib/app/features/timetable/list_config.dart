import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'list_config.m.dart';
import 'routes.dart';

final ListPageConfig<TimetableListResponse, Timetable, TimetableSort>
timetableListConfig =
    ListPageConfig<TimetableListResponse, Timetable, TimetableSort>(
      key: 'timetable',
      header: 'Timetable',
      sortOptions: TimetableSort.values,
      columns: [
        MultiColumnItem<Timetable, String?>(
          key: 'event',
          header: 'Event',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasEvent()),
          value: Fn((r) => r.model?.event),
          fields: [],
        ),
        MultiColumnItem<Timetable, DateTime?>(
          key: 'dateTime',
          header: 'Date Time',
          multi: false,
          nullable: false,
          type: const FieldItemType.dateTimeType(),
          hasValue: Fn((r) => r.model?.hasDateTime()),
          value: Fn((r) => r.model?.dateTime.toDateTime()),
          fields: [],
        ),
        MultiColumnItem<Timetable, String?>(
          key: 'location',
          header: 'Location',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasLocation()),
          value: Fn((r) => r.model?.location),
          fields: [],
        ),
        MultiColumnItem<Timetable, String?>(
          key: 'description',
          header: 'Description',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasDescription()),
          value: Fn((r) => r.model?.description),
          fields: [],
        ),
      ],
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .timetable
            .timetableList(
              TimetableListRequest(
                filters: TimetableFilters()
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
        type: FieldItemType.objectType(defaultProto: TimetableFilters()),
        card: true,
        value: Fn((r) => r.model as dynamic),
        maxColumns: 1,
        fields: [],
      ),
      onAddClicked: Fn((r) => TimetableAddRoute().push(r.context!)),
      onRowClicked: Fn(
        (r) => TimetableDetailsRoute(r.model!.id).push(r.context!),
      ),
    ).modified;
