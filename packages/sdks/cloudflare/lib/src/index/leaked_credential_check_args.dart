// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_leaked_credential_check_leaked_credential_check_args_doc}
/// The set of arguments for LeakedCredentialCheck.
/// {@endtemplate}
/// {@macro pulumi_index_leaked_credential_check_leaked_credential_check_args_doc}
class const LeakedCredentialCheckArgs({
  /// Determines whether or not Leaked Credential Checks are enabled.
  final pulumi.Input<bool?>? enabled,

  /// Defines an identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': ?enabled, 'zoneId': zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
