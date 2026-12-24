// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_config.dart';
import 'worker_config.dart';

/// Configuration for a V1 `PrivatePool`.
class const PrivatePoolV1Config({
  /// Network configuration for the pool.
  final pulumi.Input<NetworkConfig?>? networkConfig,

  /// Machine configuration for the workers in the pool.
  final pulumi.Input<WorkerConfig?>? workerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkConfig,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'workerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerConfig,
            Map<String, dynamic>
          >(workerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkConfig: pulumi.decodeOptionalObjectInput(
        map['networkConfig'],
        NetworkConfig.fromMap,
      ),
      workerConfig: pulumi.decodeOptionalObjectInput(
        map['workerConfig'],
        WorkerConfig.fromMap,
      ),
    );
  }
}
