import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../simhastha_prototype_client.dart';
import 'add_config.m.dart';

final badgesAddConfig = AddPageConfig(
  key: 'badgesAddConfig',
  header: 'Badges',
  onAddClicked: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .badges
        .badgesCreate(
          BadgesCreateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        );
    return response.id;
  }),
  multiColumnConfig: MultiColumnItem<dynamic, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: BadgesCreateRequest()),
    card: true,
    fields: [
      const MultiColumnItem<dynamic, String?>(
        key: 'name',
        header: 'Name',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, int?>(
        key: 'engagement',
        header: 'Engagement',
        multi: false,
        nullable: false,
        type: FieldItemType.intType(),
      ),
      const MultiColumnItem<dynamic, ProtobufEnum?>(
        key: 'status',
        header: 'Status',
        multi: false,
        nullable: false,
        type: FieldItemType.enumType(values: BadgeStatus.values),
      ),
    ],
  ),
).modified;
