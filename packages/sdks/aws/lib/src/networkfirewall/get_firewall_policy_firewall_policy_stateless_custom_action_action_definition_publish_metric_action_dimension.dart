// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinitionPublishMetricActionDimension({
  /// String value used in the custom metric dimension.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'value': value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(value: pulumi.decodeInput(map['value'], pulumi.decodeString));
  }
}
