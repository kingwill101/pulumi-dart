// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrganizationRootPolicyType({
  /// Status of the policy type as it relates to the associated root.
  required final pulumi.Input<String> status,

  /// Type of the policy.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'status': status, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
