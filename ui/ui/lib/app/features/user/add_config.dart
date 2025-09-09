import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

import '../../simhastha_prototype_client.dart';
import 'add_config.m.dart';

final userAddConfig = AddPageConfig(
  key: 'userAddConfig',
  header: 'User',
  onAddClicked: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .user
        .userCreate(
          UserCreateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        );
    return response.id;
  }),
  multiColumnConfig: MultiColumnItem<dynamic, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: UserCreateRequest()),
    card: true,
    fields: [
      const MultiColumnItem<dynamic, String?>(
        key: 'authName',
        header: 'Auth Name',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'password',
        header: 'Password',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'name',
        header: 'Name',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      MultiColumnItem<dynamic, List<Role>?>(
        key: 'roles',
        header: 'Roles',
        multi: true,
        nullable: false,
        type: FieldItemType.objectType(config: Fn0(() => roleListConfig)),
        fields: [],
      ),
    ],
  ),
).modified;
