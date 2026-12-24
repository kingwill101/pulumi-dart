// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_recovery_control_routing_control_routing_control_args_doc}
/// The set of arguments for RoutingControl.
/// {@endtemplate}
/// {@macro pulumi_route53_recovery_control_routing_control_routing_control_args_doc}
class const RoutingControlArgs({
  /// ARN of the cluster in which this routing control will reside.
  required final pulumi.Input<String> clusterArn,

  /// ARN of the control panel in which this routing control will reside.
  final pulumi.Input<String?>? controlPanelArn,

  /// The name describing the routing control.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterArn': clusterArn,
      'controlPanelArn': ?controlPanelArn,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterArn: pulumi.decodeInput(map['clusterArn'], pulumi.decodeString),
      controlPanelArn: pulumi.decodeOptionalInput(
        map['controlPanelArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
