import 'dart:math';

import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_proto/utils.dart';
import 'package:astra_server/astra_server.dart';
import 'package:gel/gel.dart' as edgedb;
import 'package:grpc/grpc.dart';

import 'edgeql/userCreate.edgeql.dart';
import 'edgeql/userDelete.edgeql.dart';
import 'edgeql/userList.edgeql.dart';
import 'edgeql/userRead.edgeql.dart';
import 'edgeql/userUpdate.edgeql.dart';
import 'edgeql/userUpdateRead.edgeql.dart';

extension UserServiceExtension on edgedb.Executor {
  Future<IdMessage> userCreateProto(UserCreateRequest request) async {
    final edb = this;
    final response = await edb.userCreate(
      authName: request.authName,
      password: request.password.hashed,
      name: request.name,
      roles: request.roles.map((e) => e.id).toList(),
    );
    return IdMessage(
      id: response.id,
    );
  }

  Future<UserReadResponse> userReadProto(IdMessage request) async {
    final edb = this;
    final response = await edb.userRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return UserReadResponse(
      id: response.id,
      authName: response.authName,
      type: response.type,
      name: response.name,
      roles: response.roles
          .map((userReadResponseRoles) => UserReadResponseRoles(
                id: userReadResponseRoles.id,
                name: userReadResponseRoles.name,
              ))
          .toList(),
    );
  }

  Future<IdMessage> userUpdateProto(UserUpdateRequest request) async {
    final edb = this;
    final response = await edb.userUpdate(
      id: request.id,
      authName: request.authName,
      name: request.name,
      roles: request.roles.map((e) => e.id).toList(),
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return IdMessage(
      id: response.id,
    );
  }

  Future<UserUpdateReadResponse> userUpdateReadProto(IdMessage request) async {
    final edb = this;
    final response = await edb.userUpdateRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return UserUpdateReadResponse(
      id: response.id,
      authName: response.authName,
      name: response.name,
      roles: response.roles
          .map((userUpdateReadResponseRoles) => UserUpdateReadResponseRoles(
                id: userUpdateReadResponseRoles.id,
                name: userUpdateReadResponseRoles.name,
              ))
          .toList(),
    );
  }

  Future<OkMessage> userDeleteProto(IdMessage request) async {
    final edb = this;
    await edb.userDelete(
      id: request.id,
    );
    return OkMessage();
  }

  Future<UserListResponse> userListProto(UserListRequest request) async {
    final edb = this;
    final cursor =
        Cursor.decode(request.cursor, UserSort.valueOf, UserFilters());
    var filters = cursor?.filters ?? request.filters;
    final sort = cursor?.sort ?? request.sort;
    final response = await edb.userList(
      cursor: cursor?.id,
      search: request.search,
      limit: min(1000, request.limit),
    );
    var nextCursor = request.cursor;
    if (response.items.isNotEmpty) {
      filters ??= UserFilters();
      filters.freeze();
      switch (sort) {
        default:
      }
      nextCursor =
          Cursor(id: response.items.last.id, sort: sort, filters: filters)
              .encode();
    }
    return UserListResponse(
      items: response.items
          .map((user) => User(
                id: user.id,
                authName: user.authName,
                type: user.type,
                name: user.name,
                roles: user.roles
                    .map((userRoles) => UserRoles(
                          id: userRoles.id,
                          name: userRoles.name,
                        ))
                    .toList(),
              ))
          .toList(),
      cursor: nextCursor,
    );
  }
}
