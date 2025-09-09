import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../simhastha_prototype_client.dart';
import 'add_config.m.dart';

final reportAddConfig = AddPageConfig(
  key: 'reportAddConfig',
  header: 'Report',
  onAddClicked: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .report
        .reportCreate(
          ReportCreateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        );
    return response.id;
  }),
  multiColumnConfig: MultiColumnItem<dynamic, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: ReportCreateRequest()),
    card: true,
    fields: [
      const MultiColumnItem<dynamic, String?>(
        key: 'reporterName',
        header: 'Reporter Name',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, ProtobufEnum?>(
        key: 'concern',
        header: 'Concern',
        multi: false,
        nullable: false,
        type: FieldItemType.enumType(values: Concern.values),
      ),
      const MultiColumnItem<dynamic, AstraFile?>(
        key: 'photo',
        header: 'Photo',
        multi: false,
        nullable: false,
        type: FieldItemType.fileType(['image/jpeg', 'image/png', 'image/webp']),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'description',
        header: 'Description',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, AstraFile?>(
        key: 'aadharOfReporter',
        header: 'Aadhar Of Reporter',
        multi: false,
        nullable: false,
        type: FieldItemType.fileType(['image/jpeg', 'image/png', 'image/webp']),
      ),
      MultiColumnItem<dynamic, List<Tags>?>(
        key: 'tags',
        header: 'Tags',
        multi: true,
        nullable: false,
        type: FieldItemType.objectType(config: Fn0(() => tagsListConfig)),
        fields: [],
      ),
    ],
  ),
).modified;
