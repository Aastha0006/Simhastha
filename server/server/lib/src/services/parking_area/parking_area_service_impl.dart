import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_server/astra_server.dart';
import 'package:grpc/grpc.dart';

import 'parking_area_extensions.dart';

class ParkingAreaServiceImpl extends ParkingAreaServiceBase {
  @override
  Future<IdMessage> parkingAreaCreate(
      ServiceCall call, ParkingAreaCreateRequest request) async {
    await call.checkAccess('parkingArea', 'create');
    return (await call.edgedb).parkingAreaCreateProto(request);
  }

  @override
  Future<ParkingAreaReadResponse> parkingAreaRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('parkingArea', 'read', id: request.id);
    return (await call.edgedb).parkingAreaReadProto(request);
  }

  @override
  Future<IdMessage> parkingAreaUpdate(
      ServiceCall call, ParkingAreaUpdateRequest request) async {
    await call.checkAccess('parkingArea', 'update', id: request.id);
    return (await call.edgedb).parkingAreaUpdateProto(request);
  }

  @override
  Future<ParkingAreaUpdateReadResponse> parkingAreaUpdateRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('parkingArea', 'update', id: request.id);
    return (await call.edgedb).parkingAreaUpdateReadProto(request);
  }

  @override
  Future<OkMessage> parkingAreaDelete(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('parkingArea', 'delete', id: request.id);
    return (await call.edgedb).parkingAreaDeleteProto(request);
  }

  @override
  Future<ParkingAreaListResponse> parkingAreaList(
      ServiceCall call, ParkingAreaListRequest request) async {
    await call.checkAccess('parkingArea', 'read');
    return (await call.edgedb).parkingAreaListProto(request);
  }

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> parkingAreaCreate_Pre(
          ServiceCall c, Future<ParkingAreaCreateRequest> r) =>
      withTelemetry(c, r, 'parkingAreaCreate', parkingAreaCreate);

  @override
  // ignore: non_constant_identifier_names
  Future<ParkingAreaReadResponse> parkingAreaRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'parkingAreaRead', parkingAreaRead);

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> parkingAreaUpdate_Pre(
          ServiceCall c, Future<ParkingAreaUpdateRequest> r) =>
      withTelemetry(c, r, 'parkingAreaUpdate', parkingAreaUpdate);

  @override
  // ignore: non_constant_identifier_names
  Future<ParkingAreaUpdateReadResponse> parkingAreaUpdateRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'parkingAreaUpdateRead', parkingAreaUpdateRead);

  @override
  // ignore: non_constant_identifier_names
  Future<OkMessage> parkingAreaDelete_Pre(ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'parkingAreaDelete', parkingAreaDelete);

  @override
  // ignore: non_constant_identifier_names
  Future<ParkingAreaListResponse> parkingAreaList_Pre(
          ServiceCall c, Future<ParkingAreaListRequest> r) =>
      withTelemetry(c, r, 'parkingAreaList', parkingAreaList);
}
