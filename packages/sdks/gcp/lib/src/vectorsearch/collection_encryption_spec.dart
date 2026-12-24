// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CollectionEncryptionSpec({
  /// Resource name of the Cloud KMS key used to protect the resource.
  /// The Cloud KMS key must be in the same region as the resource. It must have
  /// the format
  /// `projects/{project}/locations/{location}/keyRings/{key_ring}/cryptoKeys/{crypto_key}`.
  required final pulumi.Input<String> cryptoKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cryptoKeyName': cryptoKeyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cryptoKeyName: pulumi.decodeInput(
        map['cryptoKeyName'],
        pulumi.decodeString,
      ),
    );
  }
}
