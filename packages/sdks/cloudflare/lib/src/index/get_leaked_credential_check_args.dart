// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_leaked_credential_check_get_leaked_credential_check_args_doc}
/// Arguments for getLeakedCredentialCheck.
/// {@endtemplate}
/// {@macro pulumi_index_get_leaked_credential_check_get_leaked_credential_check_args_doc}
class const GetLeakedCredentialCheckArgs({
  /// Defines an identifier.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'zoneId': ?zoneId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
