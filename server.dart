import 'dart:io';

i
import 'package:simhastha_prototype_server/config.dart';

Future<void> main(List<String> args) async {
  AstraServer.instance.config = serverConfig;

  ProcessSignal.sigint.watch().listen((_) async {
    await AstraServer.instance.close();
    exit(0);
  });
  await AstraServer.instance.start();

  // Only on development
  await HotReloader.create(
    onAfterReload: (_) async {
      await AstraServer.instance.close();
      AstraServer.instance.config = serverConfig;
      await AstraServer.instance.start();
    },
  );
}
