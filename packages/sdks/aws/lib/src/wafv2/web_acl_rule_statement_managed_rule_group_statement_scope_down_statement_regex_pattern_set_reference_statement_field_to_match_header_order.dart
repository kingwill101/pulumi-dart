// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WebAclRuleStatementManagedRuleGroupStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchHeaderOrder({
  /// How to handle requests with headers larger than the inspection limit. Valid values: `CONTINUE`, `MATCH`, `NO_MATCH`.
  required final pulumi.Input<String> oversizeHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'oversizeHandling': oversizeHandling};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oversizeHandling: pulumi.decodeInput(
        map['oversizeHandling'],
        pulumi.decodeString,
      ),
    );
  }
}
