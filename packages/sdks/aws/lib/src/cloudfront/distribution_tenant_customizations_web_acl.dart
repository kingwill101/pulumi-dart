// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionTenantCustomizationsWebAcl({
  /// Action to take for the web ACL. Valid values: `allow`, `block`.
  final pulumi.Input<String?>? action,

  /// ARN of the distribution tenant.
  final pulumi.Input<String?>? arn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': ?action, 'arn': ?arn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
    );
  }
}
