// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchCookiesMatchPattern({
  final pulumi.Input<Map<String, dynamic>?>? all,

  /// List of cookie names to exclude from inspection.
  final pulumi.Input<List<String>?>? excludedCookies,

  /// List of cookie names to inspect.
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
