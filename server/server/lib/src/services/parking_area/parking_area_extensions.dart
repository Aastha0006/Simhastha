import 'dart:math';

import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_proto/utils.dart';
import 'package:gel/gel.dart' as edgedb;
import 'package:grpc/grpc.dart';

import 'edgeql/parkingAreaCreate.edgeql.dart';
import 'edgeql/parkingAreaDelete.edgeql.dart';
import 'edgeql/parkingAreaList.edgeql.dart';
import 'edgeql/parkingAreaRead.edgeql.dart';
import 'edgeql/parkingAreaUpdate.edgeql.dart';
import 'edgeql/parkingAreaUpdateRead.edgeql.dart';

extension ParkingAreaServiceExtension on edgedb.Executor {
  Future<IdMessage> parkingAreaCreateProto(
      ParkingAreaCreateRequest request) async {
    final edb = this;
    final response = await edb.parkingAreaCreate(
      parking: request.parking.map((e) => e.id).toList(),
    );
    return IdMessage(
      id: response.id,
    );
  }

  Future<ParkingAreaReadResponse> parkingAreaReadProto(
      IdMessage request) async {
    final edb = this;
    final response = await edb.parkingAreaRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return ParkingAreaReadResponse(
      id: response.id,
      parking: response.parking
          .map((parkingAreaReadResponseParking) =>
              ParkingAreaReadResponseParking(
                id: parkingAreaReadResponseParking.id,
                name: parkingAreaReadResponseParking.name,
              ))
          .toList(),
    );
  }

  Future<IdMessage> parkingAreaUpdateProto(
      ParkingAreaUpdateRequest request) async {
    final edb = this;
    final response = await edb.parkingAreaUpdate(
      id: request.id,
      parking: request.parking.map((e) => e.id).toList(),
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return IdMessage(
      id: response.id,
    );
  }

  Future<ParkingAreaUpdateReadResponse> parkingAreaUpdateReadProto(
      IdMessage request) async {
    final edb = this;
    final response = await edb.parkingAreaUpdateRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return ParkingAreaUpdateReadResponse(
      id: response.id,
      parking: response.parking
          .map((parkingAreaUpdateReadResponseParking) =>
              ParkingAreaUpdateReadResponseParking(
                id: parkingAreaUpdateReadResponseParking.id,
                name: parkingAreaUpdateReadResponseParking.name,
              ))
          .toList(),
    );
  }

  Future<OkMessage> parkingAreaDeleteProto(IdMessage request) async {
    final edb = this;
    await edb.parkingAreaDelete(
      id: request.id,
    );
    return OkMessage();
  }

  Future<ParkingAreaListResponse> parkingAreaListProto(
      ParkingAreaListRequest request) async {
    final edb = this;
    final cursor = Cursor.decode(
        request.cursor, ParkingAreaSort.valueOf, ParkingAreaFilters());
    var filters = cursor?.filters ?? request.filters;
    final sort = cursor?.sort ?? request.sort;
    final response = await edb.parkingAreaList(
      cursor: cursor?.id,
      search: request.search,
      limit: min(1000, request.limit),
    );
    var nextCursor = request.cursor;
    if (response.items.isNotEmpty) {
      filters ??= ParkingAreaFilters();
      filters.freeze();
      switch (sort) {
        default:
      }
      nextCursor =
          Cursor(id: response.items.last.id, sort: sort, filters: filters)
              .encode();
    }
    return ParkingAreaListResponse(
      items: response.items
          .map((parkingArea) => ParkingArea(
                id: parkingArea.id,
                parking: parkingArea.parking
                    .map((parkingAreaParking) => ParkingAreaParking(
                          id: parkingAreaParking.id,
                          name: parkingAreaParking.name,
                        ))
                    .toList(),
              ))
          .toList(),
      cursor: nextCursor,
    );
  }
}
