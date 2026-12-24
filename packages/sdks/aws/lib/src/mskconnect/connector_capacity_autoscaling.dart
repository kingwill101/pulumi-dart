// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_capacity_autoscaling_scale_in_policy.dart';
import 'connector_capacity_autoscaling_scale_out_policy.dart';

class const ConnectorCapacityAutoscaling({
  /// Maximum number of workers allocated to the connector.
  required final pulumi.Input<int> maxWorkerCount,

  /// Number of microcontroller units (MCUs) allocated to each connector worker. Valid values: `1`, `2`, `4`, `8`. The default value is `1`.
  final pulumi.Input<int?>? mcuCount,

  /// Minimum number of workers allocated to the connector.
  required final pulumi.Input<int> minWorkerCount,

  /// Scale-in policy for the connector. See `scaleInPolicy` Block for details.
  final pulumi.Input<ConnectorCapacityAutoscalingScaleInPolicy?>? scaleInPolicy,

  /// Scale-out policy for the connector. See `scaleOutPolicy` Block for details.
  final pulumi.Input<ConnectorCapacityAutoscalingScaleOutPolicy?>?
  scaleOutPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxWorkerCount': maxWorkerCount,
      'mcuCount': ?mcuCount,
      'minWorkerCount': minWorkerCount,
      'scaleInPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorCapacityAutoscalingScaleInPolicy,
            Map<String, dynamic>
          >(scaleInPolicy, (value) => value.toMap()),
      'scaleOutPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorCapacityAutoscalingScaleOutPolicy,
            Map<String, dynamic>
          >(scaleOutPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxWorkerCount: pulumi.decodeInput(
        map['maxWorkerCount'],
        pulumi.decodeInt,
      ),
      mcuCount: pulumi.decodeOptionalInput(map['mcuCount'], pulumi.decodeInt),
      minWorkerCount: pulumi.decodeInput(
        map['minWorkerCount'],
        pulumi.decodeInt,
      ),
      scaleInPolicy: pulumi.decodeOptionalObjectInput(
        map['scaleInPolicy'],
        ConnectorCapacityAutoscalingScaleInPolicy.fromMap,
      ),
      scaleOutPolicy: pulumi.decodeOptionalObjectInput(
        map['scaleOutPolicy'],
        ConnectorCapacityAutoscalingScaleOutPolicy.fromMap,
      ),
    );
  }
}
