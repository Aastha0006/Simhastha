import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'list_config.m.dart';
import 'routes.dart';

final ListPageConfig<UserListResponse, User, UserSort> userListConfig =
    ListPageConfig<UserListResponse, User, UserSort>(
      key: 'user',
      header: 'User',
      sortOptions: UserSort.values,
      columns: [
        MultiColumnItem<User, String?>(
          key: 'authName',
          header: 'Auth Name',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasAuthName()),
          value: Fn((r) => r.model?.authName),
          fields: [],
        ),
        MultiColumnItem<User, String?>(
          key: 'type',
          header: 'Type',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasType()),
          value: Fn((r) => r.model?.type),
          fields: [],
        ),
        MultiColumnItem<User, String?>(
          key: 'name',
          header: 'Name',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasName()),
          value: Fn((r) => r.model?.name),
          fields: [],
        ),
        MultiColumnItem<User, List<Role>?>(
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
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .user
            .userList(
              UserListRequest(
                filters: UserFilters()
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
        type: FieldItemType.objectType(defaultProto: UserFilters()),
        card: true,
        value: Fn((r) => r.model as dynamic),
        maxColumns: 1,
        fields: [],
      ),
      onAddClicked: Fn((r) => UserAddRoute().push(r.context!)),
      onRowClicked: Fn((r) => UserDetailsRoute(r.model!.id).push(r.context!)),
    ).modified;
