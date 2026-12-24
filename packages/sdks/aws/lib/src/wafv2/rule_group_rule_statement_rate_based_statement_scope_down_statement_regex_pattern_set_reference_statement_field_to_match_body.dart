import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleGroupRuleStatementRateBasedStatementScopeDownStatementRegexPatternSetReferenceStatementFieldToMatchBody({
  final pulumi.Input<String?>? oversizeHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'oversizeHandling': ?oversizeHandling};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oversizeHandling: pulumi.decodeOptionalInput(
        map['oversizeHandling'],
        pulumi.decodeString,
      ),
    );
  }
}
