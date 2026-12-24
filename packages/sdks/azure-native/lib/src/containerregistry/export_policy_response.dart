// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The export policy for a container registry.
class ExportPolicyResponse {
  /// The value that indicates whether the policy is enabled or not.
  final pulumi.Input<String?>? status;

  /// Creates a new [ExportPolicyResponse].
  /// [status] The value that indicates whether the policy is enabled or not.
  new({pulumi.Input<String?>? status})
    : status = status ?? pulumi.Input.fromValue('enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
