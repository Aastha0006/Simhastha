import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

import '../../simhastha_prototype_client.dart';
import 'edit_config.m.dart';

final timetableEditConfig = EditPageConfig<TimetableUpdateReadResponse>(
  id: '',
  header: 'Timetable',
  getData: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .timetable
        .timetableUpdateRead(IdMessage(id: r.config.id));
    return response;
  }),
  onEditClicked: Fn((r) async {
    return await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .timetable
        .timetableUpdate(
          TimetableUpdateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        )
        .then((p) => p.id);
  }),
  onDeleteClicked: Fn((r) async {
    final client = r.ref!.read(simhasthaPrototypeClientProvider);
    await client.timetable.timetableDelete(IdMessage(id: r.config.id));
    return r.config.id;
  }),
  multiColumnConfig: MultiColumnItem<TimetableUpdateReadResponse, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: TimetableUpdateReadResponse()),
    card: true,
    value: Fn((r) => r.model),
    fields: [
      MultiColumnItem<TimetableUpdateReadResponse, String?>(
        key: 'id',
        header: 'Id',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasId()),
        value: Fn((r) => r.model?.id),
        fields: [],
      ),
      MultiColumnItem<TimetableUpdateReadResponse, String?>(
        key: 'event',
        header: 'Event',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasEvent()),
        value: Fn((r) => r.model?.event),
        fields: [],
      ),
      MultiColumnItem<TimetableUpdateReadResponse, DateTime?>(
        key: 'dateTime',
        header: 'Date Time',
        multi: false,
        nullable: false,
        type: const FieldItemType.dateTimeType(),
        hasValue: Fn((r) => r.model?.hasDateTime()),
        value: Fn((r) => r.model?.dateTime.toDateTime()),
        fields: [],
      ),
      MultiColumnItem<TimetableUpdateReadResponse, String?>(
        key: 'location',
        header: 'Location',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasLocation()),
        value: Fn((r) => r.model?.location),
        fields: [],
      ),
      MultiColumnItem<TimetableUpdateReadResponse, String?>(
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
  ),
).modified;
