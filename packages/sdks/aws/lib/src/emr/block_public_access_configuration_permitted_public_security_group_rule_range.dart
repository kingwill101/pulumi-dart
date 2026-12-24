// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BlockPublicAccessConfigurationPermittedPublicSecurityGroupRuleRange({
  /// The final port in the range of TCP ports.
  required final pulumi.Input<int> maxRange,

  /// The first port in the range of TCP ports.
  required final pulumi.Input<int> minRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxRange': maxRange, 'minRange': minRange};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxRange: pulumi.decodeInput(map['maxRange'], pulumi.decodeInt),
      minRange: pulumi.decodeInput(map['minRange'], pulumi.decodeInt),
    );
  }
}
