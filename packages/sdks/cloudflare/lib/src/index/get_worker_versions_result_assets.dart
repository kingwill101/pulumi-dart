// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_versions_result_assets_config.dart';

class const GetWorkerVersionsResultAssets({
  /// Configuration for assets within a Worker.
  required final pulumi.Input<GetWorkerVersionsResultAssetsConfig> config,

  /// Token provided upon successful upload of all files from a registered manifest.
  required final pulumi.Input<String> jwt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GetWorkerVersionsResultAssetsConfig,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'jwt': jwt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GetWorkerVersionsResultAssetsConfig.fromMap,
      ),
      jwt: pulumi.decodeInput(map['jwt'], pulumi.decodeString),
    );
  }
}
