import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../simhastha_prototype_client.dart';
import 'edit_config.m.dart';

final locationEditConfig = EditPageConfig<LocationUpdateReadResponse>(
  id: '',
  header: 'Location',
  getData: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .location
        .locationUpdateRead(IdMessage(id: r.config.id));
    return response;
  }),
  onEditClicked: Fn((r) async {
    return await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .location
        .locationUpdate(
          LocationUpdateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        )
        .then((p) => p.id);
  }),
  onDeleteClicked: Fn((r) async {
    final client = r.ref!.read(simhasthaPrototypeClientProvider);
    await client.location.locationDelete(IdMessage(id: r.config.id));
    return r.config.id;
  }),
  multiColumnConfig: MultiColumnItem<LocationUpdateReadResponse, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: LocationUpdateReadResponse()),
    card: true,
    value: Fn((r) => r.model),
    fields: [
      MultiColumnItem<LocationUpdateReadResponse, String?>(
        key: 'id',
        header: 'Id',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasId()),
        value: Fn((r) => r.model?.id),
        fields: [],
      ),
      MultiColumnItem<LocationUpdateReadResponse, ProtobufEnum?>(
        key: 'type',
        header: 'Type',
        multi: false,
        nullable: false,
        type: const FieldItemType.enumType(values: Type.values),
        hasValue: Fn((r) => r.model?.hasType()),
        value: Fn((r) => r.model?.type),
        fields: [],
      ),
      MultiColumnItem<LocationUpdateReadResponse, String?>(
        key: 'name',
        header: 'Name',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasName()),
        value: Fn((r) => r.model?.name),
        fields: [],
      ),
      MultiColumnItem<LocationUpdateReadResponse, String?>(
        key: 'address',
        header: 'Address',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasAddress()),
        value: Fn((r) => r.model?.address),
        fields: [],
      ),
      MultiColumnItem<LocationUpdateReadResponse, Point?>(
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
        fields: [],
      ),
      MultiColumnItem<LocationUpdateReadResponse, String?>(
        key: 'contact',
        header: 'Contact',
        multi: false,
        nullable: true,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasContact()),
        value: Fn((r) => r.model?.contact),
        fields: [],
      ),
      MultiColumnItem<LocationUpdateReadResponse, String?>(
        key: 'description',
        header: 'Description',
        multi: false,
        nullable: true,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasDescription()),
        value: Fn((r) => r.model?.description),
        fields: [],
      ),
      MultiColumnItem<LocationUpdateReadResponse, String?>(
        key: 'incharge',
        header: 'Incharge',
        multi: false,
        nullable: true,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasIncharge()),
        value: Fn((r) => r.model?.incharge),
        fields: [],
      ),
    ],
  ),
).modified;
