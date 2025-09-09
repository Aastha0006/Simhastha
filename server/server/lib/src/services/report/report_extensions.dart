import 'dart:math';

import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_proto/utils.dart';
import 'package:gel/gel.dart' as edgedb;
import 'package:grpc/grpc.dart';

import 'edgeql/reportCreate.edgeql.dart';
import 'edgeql/reportDelete.edgeql.dart';
import 'edgeql/reportList.edgeql.dart';
import 'edgeql/reportRead.edgeql.dart';
import 'edgeql/reportUpdate.edgeql.dart';
import 'edgeql/reportUpdateRead.edgeql.dart';

extension ReportServiceExtension on edgedb.Executor {
  Future<IdMessage> reportCreateProto(ReportCreateRequest request) async {
    final edb = this;
    final response = await edb.reportCreate(
      reporterName: request.reporterName,
      concern: request.concern.str!,
      photo: request.photo.id,
      description: request.description,
      aadharOfReporter: request.aadharOfReporter.id,
      tags: request.tags.map((e) => e.id).toList(),
    );
    return IdMessage(
      id: response.id,
    );
  }

  Future<ReportReadResponse> reportReadProto(IdMessage request) async {
    final edb = this;
    final response = await edb.reportRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return ReportReadResponse(
      id: response.id,
      reporterName: response.reporterName,
      concern: response.concern.toEnum(Concern.values),
      photo: ReportReadResponsePhoto(
        id: response.photo.id,
        name: response.photo.name,
      ),
      description: response.description,
      aadharOfReporter: ReportReadResponseAadharOfReporter(
        id: response.aadharOfReporter.id,
        name: response.aadharOfReporter.name,
      ),
      createdAt: response.createdAt.toTimestamp(),
      tags: response.tags
          .map((reportReadResponseTags) => ReportReadResponseTags(
                id: reportReadResponseTags.id,
                name: reportReadResponseTags.name,
              ))
          .toList(),
    );
  }

  Future<IdMessage> reportUpdateProto(ReportUpdateRequest request) async {
    final edb = this;
    final response = await edb.reportUpdate(
      id: request.id,
      reporterName: request.reporterName,
      concern: request.concern.str!,
      photo: request.photo.id,
      description: request.description,
      aadharOfReporter: request.aadharOfReporter.id,
      tags: request.tags.map((e) => e.id).toList(),
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return IdMessage(
      id: response.id,
    );
  }

  Future<ReportUpdateReadResponse> reportUpdateReadProto(
      IdMessage request) async {
    final edb = this;
    final response = await edb.reportUpdateRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return ReportUpdateReadResponse(
      id: response.id,
      reporterName: response.reporterName,
      concern: response.concern.toEnum(Concern.values),
      photo: ReportUpdateReadResponsePhoto(
        id: response.photo.id,
        name: response.photo.name,
      ),
      description: response.description,
      aadharOfReporter: ReportUpdateReadResponseAadharOfReporter(
        id: response.aadharOfReporter.id,
        name: response.aadharOfReporter.name,
      ),
      tags: response.tags
          .map((reportUpdateReadResponseTags) => ReportUpdateReadResponseTags(
                id: reportUpdateReadResponseTags.id,
                name: reportUpdateReadResponseTags.name,
              ))
          .toList(),
    );
  }

  Future<OkMessage> reportDeleteProto(IdMessage request) async {
    final edb = this;
    await edb.reportDelete(
      id: request.id,
    );
    return OkMessage();
  }

  Future<ReportListResponse> reportListProto(ReportListRequest request) async {
    final edb = this;
    final cursor =
        Cursor.decode(request.cursor, ReportSort.valueOf, ReportFilters());
    var filters = cursor?.filters ?? request.filters;
    final sort = cursor?.sort ?? request.sort;
    final response = await edb.reportList(
      cursor: cursor?.id,
      search: request.search,
      limit: min(1000, request.limit),
    );
    var nextCursor = request.cursor;
    if (response.items.isNotEmpty) {
      filters ??= ReportFilters();
      filters.freeze();
      switch (sort) {
        default:
      }
      nextCursor =
          Cursor(id: response.items.last.id, sort: sort, filters: filters)
              .encode();
    }
    return ReportListResponse(
      items: response.items
          .map((report) => Report(
                id: report.id,
                reporterName: report.reporterName,
                concern: report.concern.toEnum(Concern.values),
                photo: ReportPhoto(
                  id: report.photo.id,
                  name: report.photo.name,
                ),
                description: report.description,
                aadharOfReporter: ReportAadharOfReporter(
                  id: report.aadharOfReporter.id,
                  name: report.aadharOfReporter.name,
                ),
                createdAt: report.createdAt.toTimestamp(),
                tags: report.tags
                    .map((reportTags) => ReportTags(
                          id: reportTags.id,
                          name: reportTags.name,
                        ))
                    .toList(),
              ))
          .toList(),
      cursor: nextCursor,
    );
  }
}
