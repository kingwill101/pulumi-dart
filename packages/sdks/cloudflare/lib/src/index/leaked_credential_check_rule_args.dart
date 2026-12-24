// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_leaked_credential_check_rule_leaked_credential_check_rule_args_doc}
/// The set of arguments for LeakedCredentialCheckRule.
/// {@endtemplate}
/// {@macro pulumi_index_leaked_credential_check_rule_leaked_credential_check_rule_args_doc}
class const LeakedCredentialCheckRuleArgs({
  /// Defines ehe ruleset expression to use in matching the password in a request.
  final pulumi.Input<String?>? password,

  /// Defines the ruleset expression to use in matching the username in a request.
  final pulumi.Input<String?>? username,

  /// Defines an identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'username': ?username,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
