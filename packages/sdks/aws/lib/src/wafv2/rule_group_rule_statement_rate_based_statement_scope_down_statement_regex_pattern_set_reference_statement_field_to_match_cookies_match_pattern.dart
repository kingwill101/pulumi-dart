// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchCookiesMatchPattern({
  /// Empty configuration block that is used for inspecting all headers.
  final pulumi.Input<Map<String, dynamic>?>? all,
  final pulumi.Input<List<String>?>? excludedCookies,
  final pulumi.Input<List<String>?>? includedCookies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'all': ?all,
      'excludedCookies': ?excludedCookies,
      'includedCookies': ?includedCookies,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(
        map['all'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      excludedCookies: pulumi.decodeOptionalInput(
        map['excludedCookies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedCookies: pulumi.decodeOptionalInput(
        map['includedCookies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
