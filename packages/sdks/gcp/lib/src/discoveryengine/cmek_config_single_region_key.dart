// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CmekConfigSingleRegionKey({
  /// Single-regional kms key resource name which will be used to encrypt
  /// resources
  /// `projects/{project}/locations/{location}/keyRings/{keyRing}/cryptoKeys/{keyId}`.
  required final pulumi.Input<String> kmsKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKey': kmsKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString));
  }
}
