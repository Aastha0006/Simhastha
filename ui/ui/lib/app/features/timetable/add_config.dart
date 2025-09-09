import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

import '../../simhastha_prototype_client.dart';
import 'add_config.m.dart';

final timetableAddConfig = AddPageConfig(
  key: 'timetableAddConfig',
  header: 'Timetable',
  onAddClicked: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .timetable
        .timetableCreate(
          TimetableCreateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        );
    return response.id;
  }),
  multiColumnConfig: MultiColumnItem<dynamic, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: TimetableCreateRequest()),
    card: true,
    fields: [
      const MultiColumnItem<dynamic, String?>(
        key: 'event',
        header: 'Event',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, DateTime?>(
        key: 'dateTime',
        header: 'Date Time',
        multi: false,
        nullable: false,
        type: FieldItemType.dateTimeType(),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'location',
        header: 'Location',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'description',
        header: 'Description',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
    ],
  ),
).modified;
