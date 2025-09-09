import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_server/astra_server.dart';
import 'package:grpc/grpc.dart';

import 'parking_extensions.dart';

class ParkingServiceImpl extends ParkingServiceBase {
  @override
  Future<IdMessage> parkingCreate(
      ServiceCall call, ParkingCreateRequest request) async {
    await call.checkAccess('parking', 'create');
    return (await call.edgedb).parkingCreateProto(request);
  }

  @override
  Future<ParkingReadResponse> parkingRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('parking', 'read', id: request.id);
    return (await call.edgedb).parkingReadProto(request);
  }

  @override
  Future<IdMessage> parkingUpdate(
      ServiceCall call, ParkingUpdateRequest request) async {
    await call.checkAccess('parking', 'update', id: request.id);
    return (await call.edgedb).parkingUpdateProto(request);
  }

  @override
  Future<ParkingUpdateReadResponse> parkingUpdateRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('parking', 'update', id: request.id);
    return (await call.edgedb).parkingUpdateReadProto(request);
  }

  @override
  Future<OkMessage> parkingDelete(ServiceCall call, IdMessage request) async {
    await call.checkAccess('parking', 'delete', id: request.id);
    return (await call.edgedb).parkingDeleteProto(request);
  }

  @override
  Future<ParkingListResponse> parkingList(
      ServiceCall call, ParkingListRequest request) async {
    await call.checkAccess('parking', 'read');
    return (await call.edgedb).parkingListProto(request);
  }

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> parkingCreate_Pre(
          ServiceCall c, Future<ParkingCreateRequest> r) =>
      withTelemetry(c, r, 'parkingCreate', parkingCreate);

  @override
  // ignore: non_constant_identifier_names
  Future<ParkingReadResponse> parkingRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'parkingRead', parkingRead);

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> parkingUpdate_Pre(
          ServiceCall c, Future<ParkingUpdateRequest> r) =>
      withTelemetry(c, r, 'parkingUpdate', parkingUpdate);

  @override
  // ignore: non_constant_identifier_names
  Future<ParkingUpdateReadResponse> parkingUpdateRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'parkingUpdateRead', parkingUpdateRead);

  @override
  // ignore: non_constant_identifier_names
  Future<OkMessage> parkingDelete_Pre(ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'parkingDelete', parkingDelete);

  @override
  // ignore: non_constant_identifier_names
  Future<ParkingListResponse> parkingList_Pre(
          ServiceCall c, Future<ParkingListRequest> r) =>
      withTelemetry(c, r, 'parkingList', parkingList);
}
