// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_config_response.dart';
import 'worker_config_response.dart';

/// Configuration for a V1 `PrivatePool`.
class const PrivatePoolV1ConfigResponse({
  /// Network configuration for the pool.
  required final pulumi.Input<NetworkConfigResponse> networkConfig,

  /// Machine configuration for the workers in the pool.
  required final pulumi.Input<WorkerConfigResponse> workerConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkConfig':
          pulumi.Input.mapInputValue<
            NetworkConfigResponse,
            Map<String, dynamic>
          >(networkConfig, (value) => value.toMap()),
      'workerConfig':
          pulumi.Input.mapInputValue<
            WorkerConfigResponse,
            Map<String, dynamic>
          >(workerConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkConfig: pulumi.decodeObjectInput(
        map['networkConfig'],
        NetworkConfigResponse.fromMap,
      ),
      workerConfig: pulumi.decodeObjectInput(
        map['workerConfig'],
        WorkerConfigResponse.fromMap,
      ),
    );
  }
}
