import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:protobuf/protobuf.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'details_config.m.dart';
import 'routes.dart';

final DetailsPageConfig<ReportReadResponse> reportDetailsConfig =
    DetailsPageConfig<ReportReadResponse>(
      id: '',
      header: 'Report',
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .report
            .reportRead(IdMessage(id: r.config.id));
        return response;
      }),
      onEditClicked: Fn((r) => ReportEditRoute(r.config.id).push(r.context!)),
      onDeleteClicked: Fn((r) async {
        final client = r.ref!.read(simhasthaPrototypeClientProvider);
        await client.report.reportDelete(IdMessage(id: r.config.id));
        return r.config.id;
      }),
      multiColumnConfig: MultiColumnItem<ReportReadResponse, dynamic>(
        key: '',
        header: 'Basic Details',
        multi: false,
        nullable: false,
        type: FieldItemType.objectType(defaultProto: ReportReadResponse()),
        card: true,
        value: Fn((r) => r.model),
        readOnly: true,
        fields: [
          MultiColumnItem<ReportReadResponse, String?>(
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
          MultiColumnItem<ReportReadResponse, String?>(
            key: 'reporterName',
            header: 'Reporter Name',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasReporterName()),
            value: Fn((r) => r.model?.reporterName),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ReportReadResponse, ProtobufEnum?>(
            key: 'concern',
            header: 'Concern',
            multi: false,
            nullable: false,
            type: const FieldItemType.enumType(values: Concern.values),
            hasValue: Fn((r) => r.model?.hasConcern()),
            value: Fn((r) => r.model?.concern),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ReportReadResponse, AstraFile?>(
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
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ReportReadResponse, String?>(
            key: 'description',
            header: 'Description',
            multi: false,
            nullable: false,
            type: const FieldItemType.stringType(),
            hasValue: Fn((r) => r.model?.hasDescription()),
            value: Fn((r) => r.model?.description),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ReportReadResponse, AstraFile?>(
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
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ReportReadResponse, DateTime?>(
            key: 'createdAt',
            header: 'Created At',
            multi: false,
            nullable: false,
            type: const FieldItemType.dateTimeType(),
            hasValue: Fn((r) => r.model?.hasCreatedAt()),
            value: Fn((r) => r.model?.createdAt.toDateTime()),
            readOnly: true,
            fields: [],
          ),
          MultiColumnItem<ReportReadResponse, List<Tags>?>(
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
            readOnly: true,
            fields: [],
          ),
        ],
      ),
    ).modified;
