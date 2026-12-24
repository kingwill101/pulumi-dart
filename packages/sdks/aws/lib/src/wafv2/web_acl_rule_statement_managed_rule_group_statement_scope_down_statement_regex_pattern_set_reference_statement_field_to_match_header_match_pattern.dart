// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchHeaderMatchPattern({
  final pulumi.Input<Map<String, dynamic>?>? all,

  /// List of header names to exclude from inspection.
  final pulumi.Input<List<String>?>? excludedHeaders,

  /// List of header names to inspect.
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
