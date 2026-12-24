// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_dex_rule_zero_trust_dex_rule_args_doc}
/// The set of arguments for ZeroTrustDexRule.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_dex_rule_zero_trust_dex_rule_args_doc}
class const ZeroTrustDexRuleArgs({
  /// Unique identifier linked to an account.
  required final pulumi.Input<String> accountId,
  final pulumi.Input<String?>? description,

  /// The wirefilter expression to match.
  required final pulumi.Input<String> match,

  /// The name of the Rule.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'description': ?description,
      'match': match,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      match: pulumi.decodeInput(map['match'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
