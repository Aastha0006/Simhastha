import 'dart:math';

import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_proto/utils.dart';
import 'package:gel/gel.dart' as edgedb;
import 'package:grpc/grpc.dart';

import 'edgeql/badgesCreate.edgeql.dart';
import 'edgeql/badgesDelete.edgeql.dart';
import 'edgeql/badgesList.edgeql.dart';
import 'edgeql/badgesRead.edgeql.dart';
import 'edgeql/badgesUpdate.edgeql.dart';
import 'edgeql/badgesUpdateRead.edgeql.dart';

extension BadgesServiceExtension on edgedb.Executor {
  Future<IdMessage> badgesCreateProto(BadgesCreateRequest request) async {
    final edb = this;
    final response = await edb.badgesCreate(
      name: request.name,
      engagement: request.engagement,
      status: request.status.str!,
    );
    return IdMessage(
      id: response.id,
    );
  }

  Future<BadgesReadResponse> badgesReadProto(IdMessage request) async {
    final edb = this;
    final response = await edb.badgesRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return BadgesReadResponse(
      id: response.id,
      name: response.name,
      engagement: response.engagement,
      status: response.status.toEnum(BadgeStatus.values),
    );
  }

  Future<IdMessage> badgesUpdateProto(BadgesUpdateRequest request) async {
    final edb = this;
    final response = await edb.badgesUpdate(
      id: request.id,
      name: request.name,
      engagement: request.engagement,
      status: request.status.str!,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return IdMessage(
      id: response.id,
    );
  }

  Future<BadgesUpdateReadResponse> badgesUpdateReadProto(
      IdMessage request) async {
    final edb = this;
    final response = await edb.badgesUpdateRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return BadgesUpdateReadResponse(
      id: response.id,
      name: response.name,
      engagement: response.engagement,
      status: response.status.toEnum(BadgeStatus.values),
    );
  }

  Future<OkMessage> badgesDeleteProto(IdMessage request) async {
    final edb = this;
    await edb.badgesDelete(
      id: request.id,
    );
    return OkMessage();
  }

  Future<BadgesListResponse> badgesListProto(BadgesListRequest request) async {
    final edb = this;
    final cursor =
        Cursor.decode(request.cursor, BadgesSort.valueOf, BadgesFilters());
    var filters = cursor?.filters ?? request.filters;
    final sort = cursor?.sort ?? request.sort;
    final response = await edb.badgesList(
      cursor: cursor?.id,
      search: request.search,
      limit: min(1000, request.limit),
    );
    var nextCursor = request.cursor;
    if (response.items.isNotEmpty) {
      filters ??= BadgesFilters();
      filters.freeze();
      switch (sort) {
        default:
      }
      nextCursor =
          Cursor(id: response.items.last.id, sort: sort, filters: filters)
              .encode();
    }
    return BadgesListResponse(
      items: response.items
          .map((badges) => Badges(
                id: badges.id,
                name: badges.name,
                engagement: badges.engagement,
                status: badges.status.toEnum(BadgeStatus.values),
              ))
          .toList(),
      cursor: nextCursor,
    );
  }
}
