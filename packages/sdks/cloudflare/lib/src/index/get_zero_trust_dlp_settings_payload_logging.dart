// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDlpSettingsPayloadLogging({
  /// Masking level for payload logs.
  required final pulumi.Input<String> maskingLevel,

  /// Base64-encoded public key for encrypting payload logs. Null when payload logging is disabled.
  required final pulumi.Input<String> publicKey,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maskingLevel': maskingLevel,
      'publicKey': publicKey,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maskingLevel: pulumi.decodeInput(
        map['maskingLevel'],
        pulumi.decodeString,
      ),
      publicKey: pulumi.decodeInput(map['publicKey'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
