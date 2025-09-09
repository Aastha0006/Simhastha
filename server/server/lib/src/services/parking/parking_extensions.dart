import 'dart:math';

import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_proto/utils.dart';
import 'package:gel/gel.dart' as edgedb;
import 'package:grpc/grpc.dart';

import 'edgeql/parkingCreate.edgeql.dart';
import 'edgeql/parkingDelete.edgeql.dart';
import 'edgeql/parkingList.edgeql.dart';
import 'edgeql/parkingRead.edgeql.dart';
import 'edgeql/parkingUpdate.edgeql.dart';
import 'edgeql/parkingUpdateRead.edgeql.dart';

extension ParkingServiceExtension on edgedb.Executor {
  Future<IdMessage> parkingCreateProto(ParkingCreateRequest request) async {
    final edb = this;
    final response = await edb.parkingCreate(
      name: request.name,
      location: request.location,
      totalSlots: request.totalSlots,
      availableSlots: request.availableSlots,
      occupiedSlots: request.occupiedSlots,
      type: request.type.str!,
    );
    return IdMessage(
      id: response.id,
    );
  }

  Future<ParkingReadResponse> parkingReadProto(IdMessage request) async {
    final edb = this;
    final response = await edb.parkingRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return ParkingReadResponse(
      id: response.id,
      name: response.name,
      location: response.location,
      totalSlots: response.totalSlots,
      availableSlots: response.availableSlots,
      occupiedSlots: response.occupiedSlots,
      type: response.type.toEnum(SlotType.values),
    );
  }

  Future<IdMessage> parkingUpdateProto(ParkingUpdateRequest request) async {
    final edb = this;
    final response = await edb.parkingUpdate(
      id: request.id,
      name: request.name,
      location: request.location,
      totalSlots: request.totalSlots,
      availableSlots: request.availableSlots,
      occupiedSlots: request.occupiedSlots,
      type: request.type.str!,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return IdMessage(
      id: response.id,
    );
  }

  Future<ParkingUpdateReadResponse> parkingUpdateReadProto(
      IdMessage request) async {
    final edb = this;
    final response = await edb.parkingUpdateRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return ParkingUpdateReadResponse(
      id: response.id,
      name: response.name,
      location: response.location,
      totalSlots: response.totalSlots,
      availableSlots: response.availableSlots,
      occupiedSlots: response.occupiedSlots,
      type: response.type.toEnum(SlotType.values),
    );
  }

  Future<OkMessage> parkingDeleteProto(IdMessage request) async {
    final edb = this;
    await edb.parkingDelete(
      id: request.id,
    );
    return OkMessage();
  }

  Future<ParkingListResponse> parkingListProto(
      ParkingListRequest request) async {
    final edb = this;
    final cursor =
        Cursor.decode(request.cursor, ParkingSort.valueOf, ParkingFilters());
    var filters = cursor?.filters ?? request.filters;
    final sort = cursor?.sort ?? request.sort;
    final response = await edb.parkingList(
      cursor: cursor?.id,
      search: request.search,
      limit: min(1000, request.limit),
    );
    var nextCursor = request.cursor;
    if (response.items.isNotEmpty) {
      filters ??= ParkingFilters();
      filters.freeze();
      switch (sort) {
        default:
      }
      nextCursor =
          Cursor(id: response.items.last.id, sort: sort, filters: filters)
              .encode();
    }
    return ParkingListResponse(
      items: response.items
          .map((parking) => Parking(
                id: parking.id,
                name: parking.name,
                location: parking.location,
                totalSlots: parking.totalSlots,
                availableSlots: parking.availableSlots,
                occupiedSlots: parking.occupiedSlots,
                type: parking.type.toEnum(SlotType.values),
              ))
          .toList(),
      cursor: nextCursor,
    );
  }
}
