import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'details_config.m.dart';
import 'routes.dart';

final DetailsPageConfig<LocationReadResponse> locationDetailsConfig =
    DetailsPageConfig<LocationReadResponse>(
      id: '',
      header: 'Location',
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .location
            .locationRead(IdMessage(id: r.config.id));
        return response;
      }),
      onEditClicked: Fn((r) => LocationEditRoute(r.config.id).push(r.context!)),
      onDeleteClicked: Fn((r) async {
        final client = r.ref!.read(simhasthaPrototypeClientProvider);
        await client.location.locationDelete(IdMessage(id: r.config.id));
        return r.config.id;
      }),
      multiColumnConfig: MultiColumnItem<LocationReadResponse, dynamic>(
        key: '',
        header: 'Basic Details',
        multi: false,
        nullable: false,
        type: FieldItemType.objectType(defaultProto: LocationReadResponse()),
        card: true,
        value: Fn((r) => r.model),
        readOnly: true,
        fields: [
          MultiColumnItem<LocationReadResponse, String?>(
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
          MultiColumnItem<LocationReadResponse, ProtobufEnum?>(
            key: 'type',
            header: 'Type',
            multi: false,
            nullable: false,
            type: const FieldItemType.enumType(values: Type.values),
            hasValue: Fn((r) => r.model?.hasType()),
            value: Fn((r) => r.model?.type),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<LocationReadResponse, String?>(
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
          MultiColumnItem<LocationReadResponse, String?>(
            key: 'address',
            header: 'Address',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasAddress()),
            value: Fn((r) => r.model?.address),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<LocationReadResponse, Point?>(
            key: 'position',
            header: 'Position',
            multi: false,
            nullable: false,
            type: const FieldItemType.pointType(),
            hasValue: Fn((r) => r.model?.hasPosition()),
            value: Fn(
              (r) => r.model?.position != null
                  ? Point(
                      id: r.model?.position.id,
                      latitude: r.model?.position.latitude,
                      longitude: r.model?.position.longitude,
                    )
                  : null,
            ),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<LocationReadResponse, String?>(
            key: 'contact',
            header: 'Contact',
            multi: false,
            nullable: true,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasContact()),
            value: Fn((r) => r.model?.contact),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<LocationReadResponse, String?>(
            key: 'description',
            header: 'Description',
            multi: false,
            nullable: true,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasDescription()),
            value: Fn((r) => r.model?.description),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<LocationReadResponse, String?>(
            key: 'incharge',
            header: 'Incharge',
            multi: false,
            nullable: true,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasIncharge()),
            value: Fn((r) => r.model?.incharge),
            readOnly: true,
            fields: [],
          ),
        ],
      ),
    ).modified;
