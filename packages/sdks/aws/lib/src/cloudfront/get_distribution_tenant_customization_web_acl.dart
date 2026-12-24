// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDistributionTenantCustomizationWebAcl({
  required final pulumi.Input<String> action,

  /// ARN for the distribution tenant.
  required final pulumi.Input<String> arn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'action': action, 'arn': arn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
    );
  }
}
