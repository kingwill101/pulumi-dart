// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy for using ARM audience token for a container registry.
class AzureADAuthenticationAsArmPolicy {
  /// The value that indicates whether the policy is enabled or not.
  final pulumi.Input<dynamic>? status;

  /// Creates a new [AzureADAuthenticationAsArmPolicy].
  /// [status] The value that indicates whether the policy is enabled or not.
  new({pulumi.Input<dynamic>? status})
    : status = status ?? pulumi.Input.fromValue('enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
