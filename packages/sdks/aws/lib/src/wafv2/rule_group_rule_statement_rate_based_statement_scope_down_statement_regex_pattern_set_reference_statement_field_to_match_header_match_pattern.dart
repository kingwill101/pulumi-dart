// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchHeaderMatchPattern({
  /// Empty configuration block that is used for inspecting all headers.
  final pulumi.Input<Map<String, dynamic>?>? all,

  /// Array of strings that will be used for inspecting headers that do not have a key that matches one of the provided values.
  final pulumi.Input<List<String>?>? excludedHeaders,

  /// Array of strings that will be used for inspecting headers that have a key that matches one of the provided values.
  final pulumi.Input<List<String>?>? includedHeaders,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'all': ?all,
      'excludedHeaders': ?excludedHeaders,
      'includedHeaders': ?includedHeaders,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      all: pulumi.decodeOptionalInput(
        map['all'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      excludedHeaders: pulumi.decodeOptionalInput(
        map['excludedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includedHeaders: pulumi.decodeOptionalInput(
        map['includedHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
