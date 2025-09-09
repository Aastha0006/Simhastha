import 'package:astra_proto/simhastha_prototype.dart';
import 'package:astra_ui/astra_ui.dart';
import 'package:flutter/material.dart';
import 'package:grpc/grpc_or_grpcweb.dart';
import 'package:grpc/service_api.dart';

import 'app/routes.dart';
import 'app/simhastha_prototype_client.dart';
import 'super_user.dart';

Future<void> main() async {
  final config = AstraUiConfig(
    title: 'Simhastha Prototype',
    superUser: superUser,
    projectRoutes: $appRoutes,
    otherLogo: Image.asset('assets/other_logo.webp', fit: BoxFit.fill),
    signInBg: Image.asset('assets/bg.webp', fit: BoxFit.cover),
    // server: ServerConfig(
    //   httpUri: Uri.parse('https://web.simhastha-prototype.apps.kryptonait.com'),
    //   grpcUri: Uri.parse('https://api.simhastha-prototype.apps.kryptonait.com'),

    // ),
    stringEnums: const StringEnums(
      accessScopes: SimhasthaPrototypeScopes.values,
    ),
    overrides: [
      ({
        required ClientInterceptor authInterceptor,
        required GrpcOrGrpcWebClientChannel channel,
      }) => simhasthaPrototypeClientProvider.overrideWithValue(
        SimhasthaPrototypeGrpcClient(channel, interceptors: [authInterceptor]),
      ),
    ],
  );
  runAstraApp(config: config);
}
