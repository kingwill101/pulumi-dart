// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchUriFragment({
  /// What AWS WAF should do if it fails to completely parse the JSON body. Valid values are `MATCH` (default) and `NO_MATCH`.
  final pulumi.Input<String?>? fallbackBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fallbackBehavior': ?fallbackBehavior};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fallbackBehavior: pulumi.decodeOptionalInput(
        map['fallbackBehavior'],
        pulumi.decodeString,
      ),
    );
  }
}
