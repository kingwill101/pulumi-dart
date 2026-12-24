// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsStatelessRuleRuleDefinitionMatchAttributesTcpFlag({
  /// Set of flags to look for in a packet. This setting can only specify values that are also specified in `masks`. Valid values: `FIN`, `SYN`, `RST`, `PSH`, `ACK`, `URG`, `ECE`, `CWR`.
  required final pulumi.Input<List<String>> flags,

  /// Set of flags to consider in the inspection. To inspect all flags, leave this empty. Valid values: `FIN`, `SYN`, `RST`, `PSH`, `ACK`, `URG`, `ECE`, `CWR`.
  final pulumi.Input<List<String>?>? masks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'flags': flags, 'masks': ?masks};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flags: pulumi.decodeInput(
        map['flags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      masks: pulumi.decodeOptionalInput(
        map['masks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
