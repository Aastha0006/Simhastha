import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_server/astra_server.dart';
import 'package:grpc/grpc.dart';

import 'timetable_extensions.dart';

class TimetableServiceImpl extends TimetableServiceBase {
  @override
  Future<IdMessage> timetableCreate(
      ServiceCall call, TimetableCreateRequest request) async {
    await call.checkAccess('timetable', 'create');
    return (await call.edgedb).timetableCreateProto(request);
  }

  @override
  Future<TimetableReadResponse> timetableRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('timetable', 'read', id: request.id);
    return (await call.edgedb).timetableReadProto(request);
  }

  @override
  Future<IdMessage> timetableUpdate(
      ServiceCall call, TimetableUpdateRequest request) async {
    await call.checkAccess('timetable', 'update', id: request.id);
    return (await call.edgedb).timetableUpdateProto(request);
  }

  @override
  Future<TimetableUpdateReadResponse> timetableUpdateRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('timetable', 'update', id: request.id);
    return (await call.edgedb).timetableUpdateReadProto(request);
  }

  @override
  Future<OkMessage> timetableDelete(ServiceCall call, IdMessage request) async {
    await call.checkAccess('timetable', 'delete', id: request.id);
    return (await call.edgedb).timetableDeleteProto(request);
  }

  @override
  Future<TimetableListResponse> timetableList(
      ServiceCall call, TimetableListRequest request) async {
    await call.checkAccess('timetable', 'read');
    return (await call.edgedb).timetableListProto(request);
  }

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> timetableCreate_Pre(
          ServiceCall c, Future<TimetableCreateRequest> r) =>
      withTelemetry(c, r, 'timetableCreate', timetableCreate);

  @override
  // ignore: non_constant_identifier_names
  Future<TimetableReadResponse> timetableRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'timetableRead', timetableRead);

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> timetableUpdate_Pre(
          ServiceCall c, Future<TimetableUpdateRequest> r) =>
      withTelemetry(c, r, 'timetableUpdate', timetableUpdate);

  @override
  // ignore: non_constant_identifier_names
  Future<TimetableUpdateReadResponse> timetableUpdateRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'timetableUpdateRead', timetableUpdateRead);

  @override
  // ignore: non_constant_identifier_names
  Future<OkMessage> timetableDelete_Pre(ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'timetableDelete', timetableDelete);

  @override
  // ignore: non_constant_identifier_names
  Future<TimetableListResponse> timetableList_Pre(
          ServiceCall c, Future<TimetableListRequest> r) =>
      withTelemetry(c, r, 'timetableList', timetableList);
}
