// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsStatelessRuleRuleDefinitionMatchAttributesDestination({
  /// IP address or a block of IP addresses in CIDR notation. AWS Network Firewall supports all address ranges for IPv4 and IPv6.
  required final pulumi.Input<String> addressDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'addressDefinition': addressDefinition};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressDefinition: pulumi.decodeInput(
        map['addressDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
