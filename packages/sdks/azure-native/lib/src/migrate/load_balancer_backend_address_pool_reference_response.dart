// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines reference to load balancer backend address pools.
class const LoadBalancerBackendAddressPoolReferenceResponse({
  /// Gets the name of the proxy resource on the target side.
  final pulumi.Input<String?>? name,

  /// Gets the ARM resource ID of the tracked resource being referenced.
  required final pulumi.Input<String> sourceArmResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'sourceArmResourceId': sourceArmResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sourceArmResourceId: pulumi.decodeInput(
        map['sourceArmResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
