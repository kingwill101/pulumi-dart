// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchUriFragment({
  /// How to handle requests with a URI fragment that is too large to inspect. Valid values: `MATCH`, `NO_MATCH`.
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
