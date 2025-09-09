import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../simhastha_prototype_client.dart';
import 'edit_config.m.dart';

final reportEditConfig = EditPageConfig<ReportUpdateReadResponse>(
  id: '',
  header: 'Report',
  getData: Fn((r) async {
    final response = await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .report
        .reportUpdateRead(IdMessage(id: r.config.id));
    return response;
  }),
  onEditClicked: Fn((r) async {
    return await r.ref!
        .read(simhasthaPrototypeClientProvider)
        .report
        .reportUpdate(
          ReportUpdateRequest()
            ..mergeFromProto3Json(r.formData, ignoreUnknownFields: true),
        )
        .then((p) => p.id);
  }),
  onDeleteClicked: Fn((r) async {
    final client = r.ref!.read(simhasthaPrototypeClientProvider);
    await client.report.reportDelete(IdMessage(id: r.config.id));
    return r.config.id;
  }),
  multiColumnConfig: MultiColumnItem<ReportUpdateReadResponse, dynamic>(
    key: '',
    header: 'Basic Details',
    multi: false,
    nullable: false,
    type: FieldItemType.objectType(defaultProto: ReportUpdateReadResponse()),
    card: true,
    value: Fn((r) => r.model),
    fields: [
      MultiColumnItem<ReportUpdateReadResponse, String?>(
        key: 'id',
        header: 'Id',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasId()),
        value: Fn((r) => r.model?.id),
        fields: [],
      ),
      MultiColumnItem<ReportUpdateReadResponse, String?>(
        key: 'reporterName',
        header: 'Reporter Name',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasReporterName()),
        value: Fn((r) => r.model?.reporterName),
        fields: [],
      ),
      MultiColumnItem<ReportUpdateReadResponse, ProtobufEnum?>(
        key: 'concern',
        header: 'Concern',
        multi: false,
        nullable: false,
        type: const FieldItemType.enumType(values: Concern.values),
        hasValue: Fn((r) => r.model?.hasConcern()),
        value: Fn((r) => r.model?.concern),
        fields: [],
      ),
      MultiColumnItem<ReportUpdateReadResponse, AstraFile?>(
        key: 'photo',
        header: 'Photo',
        multi: false,
        nullable: false,
        type: const FieldItemType.fileType([
          'image/jpeg',
          'image/png',
          'image/webp',
        ]),
        hasValue: Fn((r) => r.model?.hasPhoto()),
        value: Fn((r) => r.model?.photo.toAstraFile),
        stringValue: Fn((r) => r.item.value?.call(r)?.name),
        fields: [],
      ),
      MultiColumnItem<ReportUpdateReadResponse, String?>(
        key: 'description',
        header: 'Description',
        multi: false,
        nullable: false,
        type: const FieldItemType.stringType(),
        hasValue: Fn((r) => r.model?.hasDescription()),
        value: Fn((r) => r.model?.description),
        fields: [],
      ),
      MultiColumnItem<ReportUpdateReadResponse, AstraFile?>(
        key: 'aadharOfReporter',
        header: 'Aadhar Of Reporter',
        multi: false,
        nullable: false,
        type: const FieldItemType.fileType([
          'image/jpeg',
          'image/png',
          'image/webp',
        ]),
        hasValue: Fn((r) => r.model?.hasAadharOfReporter()),
        value: Fn((r) => r.model?.aadharOfReporter.toAstraFile),
        stringValue: Fn((r) => r.item.value?.call(r)?.name),
        fields: [],
      ),
      MultiColumnItem<ReportUpdateReadResponse, List<Tags>?>(
        key: 'tags',
        header: 'Tags',
        multi: true,
        nullable: false,
        type: FieldItemType.objectType(config: Fn0(() => tagsListConfig)),
        value: Fn(
          (r) => r.model?.tags
              .map((tags) => Tags(id: tags.id, name: tags.name))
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
