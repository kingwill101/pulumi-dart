// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchJsonBodyMatchPattern({
  /// Empty configuration block that is used for inspecting all headers.
  final pulumi.Input<Map<String, dynamic>?>? all,
  final pulumi.Input<List<String>?>? includedPaths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'all': ?all, 'includedPaths': ?includedPaths};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(
        map['all'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      includedPaths: pulumi.decodeOptionalInput(
        map['includedPaths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
