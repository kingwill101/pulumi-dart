// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIAMPolicyAuditConfigAuditLogConfig({
  /// Specifies the identities that are exempt from these types of logging operations. Follows the same format of the `members` array for `binding`.
  final pulumi.Input<List<String>?>? exemptedMembers,

  /// Defines the logging level. `DATA_READ`, `DATA_WRITE` and `ADMIN_READ` capture different types of events. See [the audit configuration documentation](https://docs.cloud.google.com/resource-manager/reference/rest/Shared.Types/AuditConfig) for more details.
  required final pulumi.Input<String> logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exemptedMembers': ?exemptedMembers,
      'logType': logType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exemptedMembers: pulumi.decodeOptionalInput(
        map['exemptedMembers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
    );
  }
}
