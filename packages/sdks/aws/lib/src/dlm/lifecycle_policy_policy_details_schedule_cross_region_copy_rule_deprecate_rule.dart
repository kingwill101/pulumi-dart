// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRuleDeprecateRule({
  required final pulumi.Input<int> interval,
  required final pulumi.Input<String> intervalUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interval': interval,
      'intervalUnit': intervalUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      intervalUnit: pulumi.decodeInput(
        map['intervalUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
