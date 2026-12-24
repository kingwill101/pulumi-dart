// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerPoolOriginSteering({
  /// The type of origin steering policy to use.
  final pulumi.Input<String?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': ?policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
    );
  }
}
