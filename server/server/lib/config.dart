import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_server/astra_server.dart';
import 'services.dart';
import 'src/access_objects.dart';

final serverConfig = ServerConfig(
  services: services,
  accessObjects: accessObjects,
  dev: const ServerEnvConfig(
    edgedb: EdgeDbConfig(branch: 'simhastha_prototype'),
    grpcIsolateCount: 3,
  ),
  otherIsolates: () async {
    return [...(await setupGrpcOverPubSub(consumersCount: 5))];
  },
  scopesEnum: SimhasthaPrototypeScopes.values,
  // reservedTags: [vehicleEntryTag, vehicleExitTag],
  // onInit: onInit,

  // TODO: Add alertsConfig if needed
  // alertsConfig: alertsConfig
);
