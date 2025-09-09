import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_server/astra_server.dart';
import 'package:grpc/grpc.dart';

import 'location_extensions.dart';

class LocationServiceImpl extends LocationServiceBase {
  @override
  Future<IdMessage> locationCreate(
      ServiceCall call, LocationCreateRequest request) async {
    await call.checkAccess('location', 'create');
    return (await call.edgedb).locationCreateProto(request);
  }

  @override
  Future<LocationReadResponse> locationRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('location', 'read', id: request.id);
    return (await call.edgedb).locationReadProto(request);
  }

  @override
  Future<IdMessage> locationUpdate(
      ServiceCall call, LocationUpdateRequest request) async {
    await call.checkAccess('location', 'update', id: request.id);
    return (await call.edgedb).locationUpdateProto(request);
  }

  @override
  Future<LocationUpdateReadResponse> locationUpdateRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('location', 'update', id: request.id);
    return (await call.edgedb).locationUpdateReadProto(request);
  }

  @override
  Future<OkMessage> locationDelete(ServiceCall call, IdMessage request) async {
    await call.checkAccess('location', 'delete', id: request.id);
    return (await call.edgedb).locationDeleteProto(request);
  }

  @override
  Future<LocationListResponse> locationList(
      ServiceCall call, LocationListRequest request) async {
    await call.checkAccess('location', 'read');
    return (await call.edgedb).locationListProto(request);
  }

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> locationCreate_Pre(
          ServiceCall c, Future<LocationCreateRequest> r) =>
      withTelemetry(c, r, 'locationCreate', locationCreate);

  @override
  // ignore: non_constant_identifier_names
  Future<LocationReadResponse> locationRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'locationRead', locationRead);

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> locationUpdate_Pre(
          ServiceCall c, Future<LocationUpdateRequest> r) =>
      withTelemetry(c, r, 'locationUpdate', locationUpdate);

  @override
  // ignore: non_constant_identifier_names
  Future<LocationUpdateReadResponse> locationUpdateRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'locationUpdateRead', locationUpdateRead);

  @override
  // ignore: non_constant_identifier_names
  Future<OkMessage> locationDelete_Pre(ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'locationDelete', locationDelete);

  @override
  // ignore: non_constant_identifier_names
  Future<LocationListResponse> locationList_Pre(
          ServiceCall c, Future<LocationListRequest> r) =>
      withTelemetry(c, r, 'locationList', locationList);
}
