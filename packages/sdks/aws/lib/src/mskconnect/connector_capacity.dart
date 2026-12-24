// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connector_capacity_autoscaling.dart';
import 'connector_capacity_provisioned_capacity.dart';

class const ConnectorCapacity({
  /// Information about the auto scaling parameters for the connector. See `autoscaling` Block for details.
  final pulumi.Input<ConnectorCapacityAutoscaling?>? autoscaling,

  /// Details about a fixed capacity allocated to a connector. See `provisionedCapacity` Block for details.
  final pulumi.Input<ConnectorCapacityProvisionedCapacity?>?
  provisionedCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscaling':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorCapacityAutoscaling,
            Map<String, dynamic>
          >(autoscaling, (value) => value.toMap()),
      'provisionedCapacity':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectorCapacityProvisionedCapacity,
            Map<String, dynamic>
          >(provisionedCapacity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscaling: pulumi.decodeOptionalObjectInput(
        map['autoscaling'],
        ConnectorCapacityAutoscaling.fromMap,
      ),
      provisionedCapacity: pulumi.decodeOptionalObjectInput(
        map['provisionedCapacity'],
        ConnectorCapacityProvisionedCapacity.fromMap,
      ),
    );
  }
}
