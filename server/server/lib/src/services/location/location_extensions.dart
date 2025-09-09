import 'dart:math';

import 'package:astra_proto/common.dart';
import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_proto/utils.dart';
import 'package:gel/gel.dart' as edgedb;
import 'package:grpc/grpc.dart';

import 'edgeql/locationCreate.edgeql.dart';
import 'edgeql/locationDelete.edgeql.dart';
import 'edgeql/locationList.edgeql.dart';
import 'edgeql/locationRead.edgeql.dart';
import 'edgeql/locationUpdate.edgeql.dart';
import 'edgeql/locationUpdateRead.edgeql.dart';

extension LocationServiceExtension on edgedb.Executor {
  Future<IdMessage> locationCreateProto(LocationCreateRequest request) async {
    final edb = this;
    final response = await edb.locationCreate(
      type: request.type.str!,
      name: request.name,
      address: request.address,
      positionLatitude: request.position.latitude,
      positionLongitude: request.position.longitude,
      contact: request.contact,
      description: request.description,
      incharge: request.incharge,
    );
    return IdMessage(
      id: response.id,
    );
  }

  Future<LocationReadResponse> locationReadProto(IdMessage request) async {
    final edb = this;
    final response = await edb.locationRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return LocationReadResponse(
      id: response.id,
      type: response.type.toEnum(Type.values),
      name: response.name,
      address: response.address,
      position: PointReadResponse(
        id: response.position.id,
        latitude: response.position.latitude,
        longitude: response.position.longitude,
      ),
      contact: response.contact,
      description: response.description,
      incharge: response.incharge,
    );
  }

  Future<IdMessage> locationUpdateProto(LocationUpdateRequest request) async {
    final edb = this;
    final response = await edb.locationUpdate(
      id: request.id,
      type: request.type.str!,
      name: request.name,
      address: request.address,
      positionLatitude: request.position.latitude,
      positionLongitude: request.position.longitude,
      contact: request.contact,
      description: request.description,
      incharge: request.incharge,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return IdMessage(
      id: response.id,
    );
  }

  Future<LocationUpdateReadResponse> locationUpdateReadProto(
      IdMessage request) async {
    final edb = this;
    final response = await edb.locationUpdateRead(
      id: request.id,
    );
    if (response == null) {
      throw const GrpcError.notFound();
    }
    return LocationUpdateReadResponse(
      id: response.id,
      type: response.type.toEnum(Type.values),
      name: response.name,
      address: response.address,
      position: PointUpdateReadResponse(
        id: response.position.id,
        latitude: response.position.latitude,
        longitude: response.position.longitude,
      ),
      contact: response.contact,
      description: response.description,
      incharge: response.incharge,
    );
  }

  Future<OkMessage> locationDeleteProto(IdMessage request) async {
    final edb = this;
    await edb.locationDelete(
      id: request.id,
    );
    return OkMessage();
  }

  Future<LocationListResponse> locationListProto(
      LocationListRequest request) async {
    final edb = this;
    final cursor =
        Cursor.decode(request.cursor, LocationSort.valueOf, LocationFilters());
    var filters = cursor?.filters ?? request.filters;
    final sort = cursor?.sort ?? request.sort;
    final response = await edb.locationList(
      typeIn: filters?.typeIn.maybe?.map((e) => e.str!).toList(),
      nameMin: filters?.nameMin,
      nameMax: filters?.nameMax,
      sort: sort?.str,
      cursor: cursor?.id,
      search: request.search,
      limit: min(1000, request.limit),
    );
    var nextCursor = request.cursor;
    if (response.items.isNotEmpty) {
      filters ??= LocationFilters();
      filters.freeze();
      switch (sort) {
        case LocationSort.locationSort_nameAsc:
          filters =
              filters.setFieldNested(['nameMin'], response.items.last.name);
        case LocationSort.locationSort_nameDesc:
          filters =
              filters.setFieldNested(['nameMax'], response.items.last.name);
        default:
      }
      nextCursor =
          Cursor(id: response.items.last.id, sort: sort, filters: filters)
              .encode();
    }
    return LocationListResponse(
      items: response.items
          .map((location) => Location(
                id: location.id,
                type: location.type.toEnum(Type.values),
                name: location.name,
                address: location.address,
                position: Point(
                  id: location.position.id,
                  latitude: location.position.latitude,
                  longitude: location.position.longitude,
                ),
                contact: location.contact,
                description: location.description,
                incharge: location.incharge,
              ))
          .toList(),
      cursor: nextCursor,
    );
  }
}
