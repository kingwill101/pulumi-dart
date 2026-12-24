// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcfs_config_response.dart';
import 'node_pool_logging_config_response.dart';

/// Subset of NodeConfig message that has defaults.
class const NodeConfigDefaultsResponse({
  /// GCFS (Google Container File System, also known as Riptide) options.
  required final pulumi.Input<GcfsConfigResponse> gcfsConfig,

  /// Logging configuration for node pools.
  required final pulumi.Input<NodePoolLoggingConfigResponse> loggingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcfsConfig':
          pulumi.Input.mapInputValue<GcfsConfigResponse, Map<String, dynamic>>(
            gcfsConfig,
            (value) => value.toMap(),
          ),
      'loggingConfig':
          pulumi.Input.mapInputValue<
            NodePoolLoggingConfigResponse,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcfsConfig: pulumi.decodeObjectInput(
        map['gcfsConfig'],
        GcfsConfigResponse.fromMap,
      ),
      loggingConfig: pulumi.decodeObjectInput(
        map['loggingConfig'],
        NodePoolLoggingConfigResponse.fromMap,
      ),
    );
  }
}
