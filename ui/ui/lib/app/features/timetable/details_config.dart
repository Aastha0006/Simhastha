import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'details_config.m.dart';
import 'routes.dart';

final DetailsPageConfig<TimetableReadResponse> timetableDetailsConfig =
    DetailsPageConfig<TimetableReadResponse>(
      id: '',
      header: 'Timetable',
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .timetable
            .timetableRead(IdMessage(id: r.config.id));
        return response;
      }),
      onEditClicked: Fn(
        (r) => TimetableEditRoute(r.config.id).push(r.context!),
      ),
      onDeleteClicked: Fn((r) async {
        final client = r.ref!.read(simhasthaPrototypeClientProvider);
        await client.timetable.timetableDelete(IdMessage(id: r.config.id));
        return r.config.id;
      }),
      multiColumnConfig: MultiColumnItem<TimetableReadResponse, dynamic>(
        key: '',
        header: 'Basic Details',
        multi: false,
        nullable: false,
        type: FieldItemType.objectType(defaultProto: TimetableReadResponse()),
        card: true,
        value: Fn((r) => r.model),
        readOnly: true,
        fields: [
          MultiColumnItem<TimetableReadResponse, String?>(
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
          MultiColumnItem<TimetableReadResponse, String?>(
            key: 'event',
            header: 'Event',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasEvent()),
            value: Fn((r) => r.model?.event),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<TimetableReadResponse, DateTime?>(
            key: 'dateTime',
            header: 'Date Time',
            multi: false,
            nullable: false,
            type: const FieldItemType.dateTimeType(),
            hasValue: Fn((r) => r.model?.hasDateTime()),
            value: Fn((r) => r.model?.dateTime.toDateTime()),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<TimetableReadResponse, String?>(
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
          MultiColumnItem<TimetableReadResponse, String?>(
            key: 'description',
            header: 'Description',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasDescription()),
            value: Fn((r) => r.model?.description),
            readOnly: true,
            fields: [],
          ),
        ],
      ),
    ).modified;
