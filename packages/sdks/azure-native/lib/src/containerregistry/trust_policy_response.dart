// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The content trust policy for a container registry.
class TrustPolicyResponse {
  /// The value that indicates whether the policy is enabled or not.
  final pulumi.Input<String?>? status;

  /// The type of trust policy.
  final pulumi.Input<String?>? type;

  /// Creates a new [TrustPolicyResponse].
  /// [status] The value that indicates whether the policy is enabled or not.
  /// [type] The type of trust policy.
  new({pulumi.Input<String?>? status, pulumi.Input<String?>? type})
    : status = status ?? pulumi.Input.fromValue('disabled'),
      type = type ?? pulumi.Input.fromValue('Notary');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
