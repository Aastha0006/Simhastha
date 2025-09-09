import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_server/astra_server.dart';
import 'package:grpc/grpc.dart';

import 'badges_extensions.dart';

class BadgesServiceImpl extends BadgesServiceBase {
  @override
  Future<IdMessage> badgesCreate(
      ServiceCall call, BadgesCreateRequest request) async {
    await call.checkAccess('badges', 'create');
    return (await call.edgedb).badgesCreateProto(request);
  }

  @override
  Future<BadgesReadResponse> badgesRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('badges', 'read', id: request.id);
    return (await call.edgedb).badgesReadProto(request);
  }

  @override
  Future<IdMessage> badgesUpdate(
      ServiceCall call, BadgesUpdateRequest request) async {
    await call.checkAccess('badges', 'update', id: request.id);
    return (await call.edgedb).badgesUpdateProto(request);
  }

  @override
  Future<BadgesUpdateReadResponse> badgesUpdateRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('badges', 'update', id: request.id);
    return (await call.edgedb).badgesUpdateReadProto(request);
  }

  @override
  Future<OkMessage> badgesDelete(ServiceCall call, IdMessage request) async {
    await call.checkAccess('badges', 'delete', id: request.id);
    return (await call.edgedb).badgesDeleteProto(request);
  }

  @override
  Future<BadgesListResponse> badgesList(
      ServiceCall call, BadgesListRequest request) async {
    await call.checkAccess('badges', 'read');
    return (await call.edgedb).badgesListProto(request);
  }

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> badgesCreate_Pre(
          ServiceCall c, Future<BadgesCreateRequest> r) =>
      withTelemetry(c, r, 'badgesCreate', badgesCreate);

  @override
  // ignore: non_constant_identifier_names
  Future<BadgesReadResponse> badgesRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'badgesRead', badgesRead);

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> badgesUpdate_Pre(
          ServiceCall c, Future<BadgesUpdateRequest> r) =>
      withTelemetry(c, r, 'badgesUpdate', badgesUpdate);

  @override
  // ignore: non_constant_identifier_names
  Future<BadgesUpdateReadResponse> badgesUpdateRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'badgesUpdateRead', badgesUpdateRead);

  @override
  // ignore: non_constant_identifier_names
  Future<OkMessage> badgesDelete_Pre(ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'badgesDelete', badgesDelete);

  @override
  // ignore: non_constant_identifier_names
  Future<BadgesListResponse> badgesList_Pre(
          ServiceCall c, Future<BadgesListRequest> r) =>
      withTelemetry(c, r, 'badgesList', badgesList);
}
