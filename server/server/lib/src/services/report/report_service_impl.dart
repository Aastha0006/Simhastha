import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_server/astra_server.dart';
import 'package:grpc/grpc.dart';

import 'report_extensions.dart';

class ReportServiceImpl extends ReportServiceBase {
  @override
  Future<IdMessage> reportCreate(
      ServiceCall call, ReportCreateRequest request) async {
    await call.checkAccess('report', 'create');
    return (await call.edgedb).reportCreateProto(request);
  }

  @override
  Future<ReportReadResponse> reportRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('report', 'read', id: request.id);
    return (await call.edgedb).reportReadProto(request);
  }

  @override
  Future<IdMessage> reportUpdate(
      ServiceCall call, ReportUpdateRequest request) async {
    await call.checkAccess('report', 'update', id: request.id);
    return (await call.edgedb).reportUpdateProto(request);
  }

  @override
  Future<ReportUpdateReadResponse> reportUpdateRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('report', 'update', id: request.id);
    return (await call.edgedb).reportUpdateReadProto(request);
  }

  @override
  Future<OkMessage> reportDelete(ServiceCall call, IdMessage request) async {
    await call.checkAccess('report', 'delete', id: request.id);
    return (await call.edgedb).reportDeleteProto(request);
  }

  @override
  Future<ReportListResponse> reportList(
      ServiceCall call, ReportListRequest request) async {
    await call.checkAccess('report', 'read');
    return (await call.edgedb).reportListProto(request);
  }

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> reportCreate_Pre(
          ServiceCall c, Future<ReportCreateRequest> r) =>
      withTelemetry(c, r, 'reportCreate', reportCreate);

  @override
  // ignore: non_constant_identifier_names
  Future<ReportReadResponse> reportRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'reportRead', reportRead);

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> reportUpdate_Pre(
          ServiceCall c, Future<ReportUpdateRequest> r) =>
      withTelemetry(c, r, 'reportUpdate', reportUpdate);

  @override
  // ignore: non_constant_identifier_names
  Future<ReportUpdateReadResponse> reportUpdateRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'reportUpdateRead', reportUpdateRead);

  @override
  // ignore: non_constant_identifier_names
  Future<OkMessage> reportDelete_Pre(ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'reportDelete', reportDelete);

  @override
  // ignore: non_constant_identifier_names
  Future<ReportListResponse> reportList_Pre(
          ServiceCall c, Future<ReportListRequest> r) =>
      withTelemetry(c, r, 'reportList', reportList);
}
