import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

import '../../simhastha_prototype_client.dart';
import 'edit_config.m.dart';

final userEditConfig = EditPageConfig<UserUpdateReadResponse>(
  id: '',
  header: 'User',
  getData: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .user
        .userUpdateRead(IdMessage(id: r.config.id));
    return response;
  }),
  onEditClicked: Fn((r) async {
    return await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .user
        .userUpdate(
          UserUpdateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        )
        .then((p) => p.id);
  }),
  onDeleteClicked: Fn((r) async {
    final client = r.ref!.read(simhasthaPrototypeClientProvider);
    await client.user.userDelete(IdMessage(id: r.config.id));
    return r.config.id;
  }),
  multiColumnConfig: MultiColumnItem<UserUpdateReadResponse, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: UserUpdateReadResponse()),
    card: true,
    value: Fn((r) => r.model),
    fields: [
      MultiColumnItem<UserUpdateReadResponse, String?>(
        key: 'id',
        header: 'Id',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasId()),
        value: Fn((r) => r.model?.id),
        fields: [],
      ),
      MultiColumnItem<UserUpdateReadResponse, String?>(
        key: 'authName',
        header: 'Auth Name',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasAuthName()),
        value: Fn((r) => r.model?.authName),
        fields: [],
      ),
      MultiColumnItem<UserUpdateReadResponse, String?>(
        key: 'name',
        header: 'Name',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasName()),
        value: Fn((r) => r.model?.name),
        fields: [],
      ),
      MultiColumnItem<UserUpdateReadResponse, List<Role>?>(
        key: 'roles',
        header: 'Roles',
        multi: true,
        nullable: false,
        type: FieldItemType.objectType(config: Fn0(() => roleListConfig)),
        value: Fn(
          (r) => r.model?.roles
              .map((roles) => Role(id: roles.id, name: roles.name))
              .toList(),
        ),
        stringValue: Fn(
          (r) => r.item.value?.call(r)?.map((e) => e.name).join(','),
        ),
        fields: [],
      ),
    ],
  ),
).modified;
