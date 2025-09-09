import 'dart:math';

import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_proto/utils.dart';
import 'package:gel/gel.dart' as edgedb;
import 'package:grpc/grpc.dart';

import 'edgeql/timetableCreate.edgeql.dart';
import 'edgeql/timetableDelete.edgeql.dart';
import 'edgeql/timetableList.edgeql.dart';
import 'edgeql/timetableRead.edgeql.dart';
import 'edgeql/timetableUpdate.edgeql.dart';
import 'edgeql/timetableUpdateRead.edgeql.dart';

extension TimetableServiceExtension on edgedb.Executor {
  Future<IdMessage> timetableCreateProto(TimetableCreateRequest request) async {
    final edb = this;
    final response = await edb.timetableCreate(
      event: request.event,
      dateTime: request.dateTime.toDateTime(),
      location: request.location,
      description: request.description,
    );
    return IdMessage(
      id: response.id,
    );
  }

  Future<TimetableReadResponse> timetableReadProto(IdMessage request) async {
    final edb = this;
    final response = await edb.timetableRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return TimetableReadResponse(
      id: response.id,
      event: response.event,
      dateTime: response.dateTime.toTimestamp(),
      location: response.location,
      description: response.description,
    );
  }

  Future<IdMessage> timetableUpdateProto(TimetableUpdateRequest request) async {
    final edb = this;
    final response = await edb.timetableUpdate(
      id: request.id,
      event: request.event,
      dateTime: request.dateTime.toDateTime(),
      location: request.location,
      description: request.description,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return IdMessage(
      id: response.id,
    );
  }

  Future<TimetableUpdateReadResponse> timetableUpdateReadProto(
      IdMessage request) async {
    final edb = this;
    final response = await edb.timetableUpdateRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return TimetableUpdateReadResponse(
      id: response.id,
      event: response.event,
      dateTime: response.dateTime.toTimestamp(),
      location: response.location,
      description: response.description,
    );
  }

  Future<OkMessage> timetableDeleteProto(IdMessage request) async {
    final edb = this;
    await edb.timetableDelete(
      id: request.id,
    );
    return OkMessage();
  }

  Future<TimetableListResponse> timetableListProto(
      TimetableListRequest request) async {
    final edb = this;
    final cursor = Cursor.decode(
        request.cursor, TimetableSort.valueOf, TimetableFilters());
    var filters = cursor?.filters ?? request.filters;
    final sort = cursor?.sort ?? request.sort;
    final response = await edb.timetableList(
      cursor: cursor?.id,
      search: request.search,
      limit: min(1000, request.limit),
    );
    var nextCursor = request.cursor;
    if (response.items.isNotEmpty) {
      filters ??= TimetableFilters();
      filters.freeze();
      switch (sort) {
        default:
      }
      nextCursor =
          Cursor(id: response.items.last.id, sort: sort, filters: filters)
              .encode();
    }
    return TimetableListResponse(
      items: response.items
          .map((timetable) => Timetable(
                id: timetable.id,
                event: timetable.event,
                dateTime: timetable.dateTime.toTimestamp(),
                location: timetable.location,
                description: timetable.description,
              ))
          .toList(),
      cursor: nextCursor,
    );
  }
}
