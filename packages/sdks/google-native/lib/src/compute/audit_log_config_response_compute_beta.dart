// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Provides the configuration for logging a type of permissions. Example: { "audit_log_configs": [ { "log_type": "DATA_READ", "exempted_members": [ "user:jose@example.com" ] }, { "log_type": "DATA_WRITE" } ] } This enables 'DATA_READ' and 'DATA_WRITE' logging, while exempting jose@example.com from DATA_READ logging.
class const AuditLogConfigResponseComputeBeta({
  /// Specifies the identities that do not cause logging for this type of permission. Follows the same format of Binding.members.
  required final pulumi.Input<List<String>> exemptedMembers,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<bool> ignoreChildExemptions,

  /// The log type that this config enables.
  required final pulumi.Input<String> logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exemptedMembers': exemptedMembers,
      'ignoreChildExemptions': ignoreChildExemptions,
      'logType': logType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exemptedMembers: pulumi.decodeInput(
        map['exemptedMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ignoreChildExemptions: pulumi.decodeInput(
        map['ignoreChildExemptions'],
        pulumi.decodeBool,
      ),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
    );
  }
}
