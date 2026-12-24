// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_version_assets_config.dart';

class const GetWorkerVersionAssets({
  /// Configuration for assets within a Worker.
  required final pulumi.Input<GetWorkerVersionAssetsConfig> config,

  /// Token provided upon successful upload of all files from a registered manifest.
  required final pulumi.Input<String> jwt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GetWorkerVersionAssetsConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'jwt': jwt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GetWorkerVersionAssetsConfig.fromMap,
      ),
      jwt: pulumi.decodeInput(map['jwt'], pulumi.decodeString),
    );
  }
}
