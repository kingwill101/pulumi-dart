// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption settings for the service.
class const EncryptionConfigResponseMetastoreV1alpha({
  /// The fully qualified customer provided Cloud KMS key name to use for customer data encryption, in the following form:projects/{project_number}/locations/{location_id}/keyRings/{key_ring_id}/cryptoKeys/{crypto_key_id}.
  required final pulumi.Input<String> kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKey': kmsKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString));
  }
}
