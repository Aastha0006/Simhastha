import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../simhastha_prototype_client.dart';
import 'edit_config.m.dart';

final badgesEditConfig = EditPageConfig<BadgesUpdateReadResponse>(
  id: '',
  header: 'Badges',
  getData: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .badges
        .badgesUpdateRead(IdMessage(id: r.config.id));
    return response;
  }),
  onEditClicked: Fn((r) async {
    return await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .badges
        .badgesUpdate(
          BadgesUpdateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        )
        .then((p) => p.id);
  }),
  onDeleteClicked: Fn((r) async {
    final client = r.ref!.read(simhasthaPrototypeClientProvider);
    await client.badges.badgesDelete(IdMessage(id: r.config.id));
    return r.config.id;
  }),
  multiColumnConfig: MultiColumnItem<BadgesUpdateReadResponse, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: BadgesUpdateReadResponse()),
    card: true,
    value: Fn((r) => r.model),
    fields: [
      MultiColumnItem<BadgesUpdateReadResponse, String?>(
        key: 'id',
        header: 'Id',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasId()),
        value: Fn((r) => r.model?.id),
        fields: [],
      ),
      MultiColumnItem<BadgesUpdateReadResponse, String?>(
        key: 'name',
        header: 'Name',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasName()),
        value: Fn((r) => r.model?.name),
        fields: [],
      ),
      MultiColumnItem<BadgesUpdateReadResponse, int?>(
        key: 'engagement',
        header: 'Engagement',
        multi: false,
        nullable: false,
        type: const FieldItemType.intType(),
        hasValue: Fn((r) => r.model?.hasEngagement()),
        value: Fn((r) => r.model?.engagement),
        fields: [],
      ),
      MultiColumnItem<BadgesUpdateReadResponse, ProtobufEnum?>(
        key: 'status',
        header: 'Status',
        multi: false,
        nullable: false,
        type: const FieldItemType.enumType(values: BadgeStatus.values),
        hasValue: Fn((r) => r.model?.hasStatus()),
        value: Fn((r) => r.model?.status),
        fields: [],
      ),
    ],
  ),
).modified;
