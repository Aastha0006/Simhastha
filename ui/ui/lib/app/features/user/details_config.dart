import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'details_config.m.dart';
import 'routes.dart';

final DetailsPageConfig<UserReadResponse> userDetailsConfig =
    DetailsPageConfig<UserReadResponse>(
      id: '',
      header: 'User',
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .user
            .userRead(IdMessage(id: r.config.id));
        return response;
      }),
      onEditClicked: Fn((r) => UserEditRoute(r.config.id).push(r.context!)),
      onDeleteClicked: Fn((r) async {
        final client = r.ref!.read(simhasthaPrototypeClientProvider);
        await client.user.userDelete(IdMessage(id: r.config.id));
        return r.config.id;
      }),
      multiColumnConfig: MultiColumnItem<UserReadResponse, dynamic>(
        key: '',
        header: 'Basic Details',
        multi: false,
        nullable: false,
        type: FieldItemType.objectType(defaultProto: UserReadResponse()),
        card: true,
        value: Fn((r) => r.model),
        readOnly: true,
        fields: [
          MultiColumnItem<UserReadResponse, String?>(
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
          MultiColumnItem<UserReadResponse, String?>(
            key: 'authName',
            header: 'Auth Name',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasAuthName()),
            value: Fn((r) => r.model?.authName),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<UserReadResponse, String?>(
            key: 'type',
            header: 'Type',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasType()),
            value: Fn((r) => r.model?.type),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<UserReadResponse, String?>(
            key: 'name',
            header: 'Name',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasName()),
            value: Fn((r) => r.model?.name),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<UserReadResponse, List<Role>?>(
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
            readOnly: true,
            fields: [],
          ),
        ],
      ),
    ).modified;
