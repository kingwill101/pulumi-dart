// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model for API authentication for Oracle.
class const OracleAuthModelResponse({
  /// Content of the PRM file
  required final pulumi.Input<String> pemFile,

  /// Public Fingerprint
  required final pulumi.Input<String> publicFingerprint,

  /// Oracle tenant ID
  required final pulumi.Input<String> tenantId,

  /// Type of paging
  /// Expected value is 'Oracle'.
  required final pulumi.Input<String> type,

  /// Oracle user ID
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pemFile': pemFile,
      'publicFingerprint': publicFingerprint,
      'tenantId': tenantId,
      'type': type,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pemFile: pulumi.decodeInput(map['pemFile'], pulumi.decodeString),
      publicFingerprint: pulumi.decodeInput(
        map['publicFingerprint'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
