// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of the partner managed resource.
class const PartnerManagedResourcePropertiesResponse({
  /// The partner managed resource id.
  required final pulumi.Input<String> id,

  /// The partner managed ILB resource id
  required final pulumi.Input<String> internalLoadBalancerId,

  /// The partner managed SLB resource id
  required final pulumi.Input<String> standardLoadBalancerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'internalLoadBalancerId': internalLoadBalancerId,
      'standardLoadBalancerId': standardLoadBalancerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      internalLoadBalancerId: pulumi.decodeInput(
        map['internalLoadBalancerId'],
        pulumi.decodeString,
      ),
      standardLoadBalancerId: pulumi.decodeInput(
        map['standardLoadBalancerId'],
        pulumi.decodeString,
      ),
    );
  }
}
