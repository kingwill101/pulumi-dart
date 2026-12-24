// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_telemetry_type.dart';

/// Telemetry integration for the cluster.
class const ClusterTelemetry({
  /// Type of the integration.
  final pulumi.Input<ClusterTelemetryType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': ?pulumi.Input.mapOptionalInputValue<ClusterTelemetryType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        ClusterTelemetryType.fromValue,
      ),
    );
  }
}
