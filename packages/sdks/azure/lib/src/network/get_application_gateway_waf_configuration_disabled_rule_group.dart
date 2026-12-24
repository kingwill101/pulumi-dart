// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationGatewayWafConfigurationDisabledRuleGroup({
  /// The rule group where specific rules are disabled.
  required final pulumi.Input<String> ruleGroupName,

  /// A list of rules which will be disabled in that group.
  required final pulumi.Input<List<int>> rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ruleGroupName': ruleGroupName, 'rules': rules};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleGroupName: pulumi.decodeInput(
        map['ruleGroupName'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
