// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The encryption identity properties.
class const EncryptionIdentityResponse({
  /// The principal identifier associated with the encryption.
  required final pulumi.Input<String> principalId,

  /// The tenant identifier associated with the encryption.
  required final pulumi.Input<String> tenantId,

  /// The type of encryption being used. Currently the only supported type is 'SystemAssigned'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'principalId': principalId,
      'tenantId': tenantId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      principalId: pulumi.decodeInput(map['principalId'], pulumi.decodeString),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
