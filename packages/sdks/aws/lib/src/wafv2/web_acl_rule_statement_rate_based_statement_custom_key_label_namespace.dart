// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementRateBasedStatementCustomKeyLabelNamespace({
  /// Label namespace to use as the custom key.
  required final pulumi.Input<String> namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespace': namespace};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
    );
  }
}
