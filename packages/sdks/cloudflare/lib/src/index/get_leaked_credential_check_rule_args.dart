// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_leaked_credential_check_rule_get_leaked_credential_check_rule_args_doc}
/// Arguments for getLeakedCredentialCheckRule.
/// {@endtemplate}
/// {@macro pulumi_index_get_leaked_credential_check_rule_get_leaked_credential_check_rule_args_doc}
class const GetLeakedCredentialCheckRuleArgs({
  /// Defines the unique ID for this custom detection.
  required final pulumi.Input<String> detectionId,

  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'detectionId': detectionId, 'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectionId: pulumi.decodeInput(map['detectionId'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
