// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_rule_statement_size_constraint_statement_field_to_match_header_match_pattern.dart';

class const WebAclRuleStatementSizeConstraintStatementFieldToMatchHeader({
  /// Headers to inspect. See Headers Match Pattern below.
  final pulumi.Input<
    WebAclRuleStatementSizeConstraintStatementFieldToMatchHeaderMatchPattern?
  >?
  matchPattern,

  /// Parts of the headers to inspect. Valid values: `ALL`, `KEY`, `VALUE`.
  required final pulumi.Input<String> matchScope,

  /// How to handle requests with headers larger than the inspection limit. Valid values: `CONTINUE`, `MATCH`, `NO_MATCH`.
  required final pulumi.Input<String> oversizeHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'matchPattern':
          ?pulumi.Input.mapOptionalInputValue<
            WebAclRuleStatementSizeConstraintStatementFieldToMatchHeaderMatchPattern,
            Map<String, dynamic>
          >(matchPattern, (value) => value.toMap()),
      'matchScope': matchScope,
      'oversizeHandling': oversizeHandling,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      matchPattern: pulumi.decodeOptionalObjectInput(
        map['matchPattern'],
        WebAclRuleStatementSizeConstraintStatementFieldToMatchHeaderMatchPattern
            .fromMap,
      ),
      matchScope: pulumi.decodeInput(map['matchScope'], pulumi.decodeString),
      oversizeHandling: pulumi.decodeInput(
        map['oversizeHandling'],
        pulumi.decodeString,
      ),
    );
  }
}
