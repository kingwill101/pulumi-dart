// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_leaked_credential_check_rules_get_leaked_credential_check_rules_args_doc}
/// Arguments for getLeakedCredentialCheckRules.
/// {@endtemplate}
/// {@macro pulumi_index_get_leaked_credential_check_rules_get_leaked_credential_check_rules_args_doc}
class const GetLeakedCredentialCheckRulesArgs({
  /// Max items to fetch, default: 1000
  final pulumi.Input<int?>? maxItems,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxItems': ?maxItems, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxItems: pulumi.decodeOptionalInput(map['maxItems'], pulumi.decodeInt),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
