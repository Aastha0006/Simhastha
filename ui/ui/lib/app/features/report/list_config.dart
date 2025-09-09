import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:protobuf/protobuf.dart';

import '../../routes.dart';
import '../../simhastha_prototype_client.dart';
import 'list_config.m.dart';
import 'routes.dart';

final ListPageConfig<ReportListResponse, Report, ReportSort> reportListConfig =
    ListPageConfig<ReportListResponse, Report, ReportSort>(
      key: 'report',
      header: 'Report',
      sortOptions: ReportSort.values,
      columns: [
        MultiColumnItem<Report, String?>(
          key: 'reporterName',
          header: 'Reporter Name',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasReporterName()),
          value: Fn((r) => r.model?.reporterName),
          fields: [],
        ),
        MultiColumnItem<Report, ProtobufEnum?>(
          key: 'concern',
          header: 'Concern',
          multi: false,
          nullable: false,
          type: const FieldItemType.enumType(values: Concern.values),
          hasValue: Fn((r) => r.model?.hasConcern()),
          value: Fn((r) => r.model?.concern),
          fields: [],
        ),
        MultiColumnItem<Report, AstraFile?>(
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
        MultiColumnItem<Report, String?>(
          key: 'description',
          header: 'Description',
          multi: false,
          nullable: false,
          type: const FieldItemType.stringType(),
          hasValue: Fn((r) => r.model?.hasDescription()),
          value: Fn((r) => r.model?.description),
          fields: [],
        ),
        MultiColumnItem<Report, AstraFile?>(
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
        MultiColumnItem<Report, DateTime?>(
          key: 'createdAt',
          header: 'Created At',
          multi: false,
          nullable: false,
          type: const FieldItemType.dateTimeType(),
          hasValue: Fn((r) => r.model?.hasCreatedAt()),
          value: Fn((r) => r.model?.createdAt.toDateTime()),
          fields: [],
        ),
        MultiColumnItem<Report, List<Tags>?>(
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
      getData: Fn((r) async {
        final response = await r.ref!
            .read(simhasthaPrototypeClientProvider)
            .report
            .reportList(
              ReportListRequest(
                filters: ReportFilters()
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
        type: FieldItemType.objectType(defaultProto: ReportFilters()),
        card: true,
        value: Fn((r) => r.model as dynamic),
        maxColumns: 1,
        fields: [],
      ),
      onAddClicked: Fn((r) => ReportAddRoute().push(r.context!)),
      onRowClicked: Fn((r) => ReportDetailsRoute(r.model!.id).push(r.context!)),
    ).modified;
