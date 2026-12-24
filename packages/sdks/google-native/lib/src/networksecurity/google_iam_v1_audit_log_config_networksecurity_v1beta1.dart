// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_iam_v1_audit_log_config_log_type_networksecurity_v1beta1.dart';

/// Provides the configuration for logging a type of permissions. Example: { "audit_log_configs": [ { "log_type": "DATA_READ", "exempted_members": [ "user:jose@example.com" ] }, { "log_type": "DATA_WRITE" } ] } This enables 'DATA_READ' and 'DATA_WRITE' logging, while exempting jose@example.com from DATA_READ logging.
class const GoogleIamV1AuditLogConfigNetworksecurityV1beta1({
  /// Specifies the identities that do not cause logging for this type of permission. Follows the same format of Binding.members.
  final pulumi.Input<List<String>?>? exemptedMembers,

  /// The log type that this config enables.
  final pulumi.Input<GoogleIamV1AuditLogConfigLogTypeNetworksecurityV1beta1?>?
  logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exemptedMembers': ?exemptedMembers,
      'logType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleIamV1AuditLogConfigLogTypeNetworksecurityV1beta1,
            String
          >(logType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exemptedMembers: pulumi.decodeOptionalInput(
        map['exemptedMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logType: pulumi.decodeEnumOptionalInput(
        map['logType'],
        GoogleIamV1AuditLogConfigLogTypeNetworksecurityV1beta1.fromValue,
      ),
    );
  }
}
