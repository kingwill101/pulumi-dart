// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsStatelessRuleRuleDefinitionMatchAttributesDestinationPort({
  /// Lower limit of the port range. This must be less than or equal to the `toPort`.
  required final pulumi.Input<int> fromPort,

  /// Upper limit of the port range. This must be greater than or equal to the `fromPort`.
  final pulumi.Input<int?>? toPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fromPort': fromPort, 'toPort': ?toPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fromPort: pulumi.decodeInput(map['fromPort'], pulumi.decodeInt),
      toPort: pulumi.decodeOptionalInput(map['toPort'], pulumi.decodeInt),
    );
  }
}
