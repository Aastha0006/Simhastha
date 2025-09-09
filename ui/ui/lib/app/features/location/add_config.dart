import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../simhastha_prototype_client.dart';
import 'add_config.m.dart';

final locationAddConfig = AddPageConfig(
  key: 'locationAddConfig',
  header: 'Location',
  onAddClicked: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .location
        .locationCreate(
          LocationCreateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        );
    return response.id;
  }),
  multiColumnConfig: MultiColumnItem<dynamic, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: LocationCreateRequest()),
    card: true,
    fields: [
      const MultiColumnItem<dynamic, ProtobufEnum?>(
        key: 'type',
        header: 'Type',
        multi: false,
        nullable: false,
        type: FieldItemType.enumType(values: Type.values),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'name',
        header: 'Name',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'address',
        header: 'Address',
        multi: false,
        nullable: false,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, Point?>(
        key: 'position',
        header: 'Position',
        multi: false,
        nullable: false,
        type: FieldItemType.pointType(),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'contact',
        header: 'Contact',
        multi: false,
        nullable: true,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'description',
        header: 'Description',
        multi: false,
        nullable: true,
        type: FieldItemType.stringType(),
      ),
      const MultiColumnItem<dynamic, String?>(
        key: 'incharge',
        header: 'Incharge',
        multi: false,
        nullable: true,
        type: FieldItemType.stringType(),
      ),
    ],
  ),
).modified;
