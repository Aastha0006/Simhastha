import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_server/astra_server.dart';
import 'package:grpc/grpc.dart';

import 'user_extensions.dart';

class UserServiceImpl extends UserServiceBase {
  @override
  Future<IdMessage> userCreate(
      ServiceCall call, UserCreateRequest request) async {
    await call.checkAccess('user', 'create');
    return (await call.edgedb).userCreateProto(request);
  }

  @override
  Future<UserReadResponse> userRead(ServiceCall call, IdMessage request) async {
    await call.checkAccess('user', 'read', id: request.id);
    return (await call.edgedb).userReadProto(request);
  }

  @override
  Future<IdMessage> userUpdate(
      ServiceCall call, UserUpdateRequest request) async {
    await call.checkAccess('user', 'update', id: request.id);
    return (await call.edgedb).userUpdateProto(request);
  }

  @override
  Future<UserUpdateReadResponse> userUpdateRead(
      ServiceCall call, IdMessage request) async {
    await call.checkAccess('user', 'update', id: request.id);
    return (await call.edgedb).userUpdateReadProto(request);
  }

  @override
  Future<OkMessage> userDelete(ServiceCall call, IdMessage request) async {
    await call.checkAccess('user', 'delete', id: request.id);
    return (await call.edgedb).userDeleteProto(request);
  }

  @override
  Future<UserListResponse> userList(
      ServiceCall call, UserListRequest request) async {
    await call.checkAccess('user', 'read');
    return (await call.edgedb).userListProto(request);
  }

  @override
  Future<IdMessage> userCreateSuper(
      ServiceCall call, UserCreateRequest request) async {
    if (await AstraServer.instance.superAuthId != null) {
      throw const GrpcError.unauthenticated();
    }
    final auth = await userCreate(call, request..authName = 'admin');
    await Astra.onSuperUserCreate();
    return auth;
  }

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> userCreate_Pre(
          ServiceCall c, Future<UserCreateRequest> r) =>
      withTelemetry(c, r, 'userCreate', userCreate);

  @override
  // ignore: non_constant_identifier_names
  Future<UserReadResponse> userRead_Pre(ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'userRead', userRead);

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> userUpdate_Pre(
          ServiceCall c, Future<UserUpdateRequest> r) =>
      withTelemetry(c, r, 'userUpdate', userUpdate);

  @override
  // ignore: non_constant_identifier_names
  Future<UserUpdateReadResponse> userUpdateRead_Pre(
          ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'userUpdateRead', userUpdateRead);

  @override
  // ignore: non_constant_identifier_names
  Future<OkMessage> userDelete_Pre(ServiceCall c, Future<IdMessage> r) =>
      withTelemetry(c, r, 'userDelete', userDelete);

  @override
  // ignore: non_constant_identifier_names
  Future<UserListResponse> userList_Pre(
          ServiceCall c, Future<UserListRequest> r) =>
      withTelemetry(c, r, 'userList', userList);

  @override
  // ignore: non_constant_identifier_names
  Future<IdMessage> userCreateSuper_Pre(
          ServiceCall c, Future<UserCreateRequest> r) =>
      withTelemetry(c, r, 'userCreateSuper', userCreateSuper);
}
