// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'gcfs_config.dart';
import 'node_pool_logging_config.dart';

/// Subset of NodeConfig message that has defaults.
class const NodeConfigDefaults({
  /// GCFS (Google Container File System, also known as Riptide) options.
  final pulumi.Input<GcfsConfig?>? gcfsConfig,

  /// Logging configuration for node pools.
  final pulumi.Input<NodePoolLoggingConfig?>? loggingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gcfsConfig':
          ?pulumi.Input.mapOptionalInputValue<GcfsConfig, Map<String, dynamic>>(
            gcfsConfig,
            (value) => value.toMap(),
          ),
      'loggingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            NodePoolLoggingConfig,
            Map<String, dynamic>
          >(loggingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcfsConfig: pulumi.decodeOptionalObjectInput(
        map['gcfsConfig'],
        GcfsConfig.fromMap,
      ),
      loggingConfig: pulumi.decodeOptionalObjectInput(
        map['loggingConfig'],
        NodePoolLoggingConfig.fromMap,
      ),
    );
  }
}
