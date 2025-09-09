import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'details_config.m.dart';
import 'routes.dart';

final DetailsPageConfig<BadgesReadResponse> badgesDetailsConfig =
    DetailsPageConfig<BadgesReadResponse>(
      id: '',
      header: 'Badges',
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .badges
            .badgesRead(IdMessage(id: r.config.id));
        return response;
      }),
      onEditClicked: Fn((r) => BadgesEditRoute(r.config.id).push(r.context!)),
      onDeleteClicked: Fn((r) async {
        final client = r.ref!.read(simhasthaPrototypeClientProvider);
        await client.badges.badgesDelete(IdMessage(id: r.config.id));
        return r.config.id;
      }),
      multiColumnConfig: MultiColumnItem<BadgesReadResponse, dynamic>(
        key: '',
        header: 'Basic Details',
        multi: false,
        nullable: false,
        type: FieldItemType.objectType(defaultProto: BadgesReadResponse()),
        card: true,
        value: Fn((r) => r.model),
        readOnly: true,
        fields: [
          MultiColumnItem<BadgesReadResponse, String?>(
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
          MultiColumnItem<BadgesReadResponse, String?>(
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
          MultiColumnItem<BadgesReadResponse, int?>(
            key: 'engagement',
            header: 'Engagement',
            multi: false,
            nullable: false,
            type: const FieldItemType.intType(),
            hasValue: Fn((r) => r.model?.hasEngagement()),
            value: Fn((r) => r.model?.engagement),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<BadgesReadResponse, ProtobufEnum?>(
            key: 'status',
            header: 'Status',
            multi: false,
            nullable: false,
            type: const FieldItemType.enumType(values: BadgeStatus.values),
            hasValue: Fn((r) => r.model?.hasStatus()),
            value: Fn((r) => r.model?.status),
            readOnly: true,
            fields: [],
          ),
        ],
      ),
    ).modified;
