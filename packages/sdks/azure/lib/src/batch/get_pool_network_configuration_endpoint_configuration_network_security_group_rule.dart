// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPoolNetworkConfigurationEndpointConfigurationNetworkSecurityGroupRule({
  /// The action that should be taken for a specified IP address, subnet range or tag.
  required final pulumi.Input<String> access,

  /// The priority for this rule.
  required final pulumi.Input<int> priority,

  /// The source address prefix or tag to match for the rule.
  required final pulumi.Input<String> sourceAddressPrefix,

  /// The source port ranges to match for the rule.
  required final pulumi.Input<List<String>> sourcePortRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': access,
      'priority': priority,
      'sourceAddressPrefix': sourceAddressPrefix,
      'sourcePortRanges': sourcePortRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeInput(map['access'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      sourceAddressPrefix: pulumi.decodeInput(
        map['sourceAddressPrefix'],
        pulumi.decodeString,
      ),
      sourcePortRanges: pulumi.decodeInput(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
