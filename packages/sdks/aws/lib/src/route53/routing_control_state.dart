// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering RoutingControl resources.
class const RoutingControlState({
  /// ARN of the routing control.
  final pulumi.Input<String?>? arn,

  /// ARN of the cluster in which this routing control will reside.
  final pulumi.Input<String?>? clusterArn,

  /// ARN of the control panel in which this routing control will reside.
  final pulumi.Input<String?>? controlPanelArn,

  /// The name describing the routing control.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,

  /// Status of routing control. `PENDING` when it is being created/updated, `PENDING_DELETION` when it is being deleted, and `DEPLOYED` otherwise.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'clusterArn': ?clusterArn,
      'controlPanelArn': ?controlPanelArn,
      'name': ?name,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      clusterArn: pulumi.decodeOptionalInput(
        map['clusterArn'],
        pulumi.decodeString,
      ),
      controlPanelArn: pulumi.decodeOptionalInput(
        map['controlPanelArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
