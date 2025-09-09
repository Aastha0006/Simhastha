import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:protobuf/protobuf.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'list_config.m.dart';
import 'routes.dart';

final ListPageConfig<BadgesListResponse, Badges, BadgesSort> badgesListConfig =
    ListPageConfig<BadgesListResponse, Badges, BadgesSort>(
      key: 'badges',
      header: 'Badges',
      sortOptions: BadgesSort.values,
      columns: [
        MultiColumnItem<Badges, String?>(
          key: 'name',
          header: 'Name',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasName()),
          value: Fn((r) => r.model?.name),
          fields: [],
        ),
        MultiColumnItem<Badges, int?>(
          key: 'engagement',
          header: 'Engagement',
          multi: false,
          nullable: false,
          type: const FieldItemType.intType(),
          hasValue: Fn((r) => r.model?.hasEngagement()),
          value: Fn((r) => r.model?.engagement),
          fields: [],
        ),
        MultiColumnItem<Badges, ProtobufEnum?>(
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
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .badges
            .badgesList(
              BadgesListRequest(
                filters: BadgesFilters()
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
        type: FieldItemType.objectType(defaultProto: BadgesFilters()),
        card: true,
        value: Fn((r) => r.model as dynamic),
        maxColumns: 1,
        fields: [],
      ),
      onAddClicked: Fn((r) => BadgesAddRoute().push(r.context!)),
      onRowClicked: Fn((r) => BadgesDetailsRoute(r.model!.id).push(r.context!)),
    ).modified;
