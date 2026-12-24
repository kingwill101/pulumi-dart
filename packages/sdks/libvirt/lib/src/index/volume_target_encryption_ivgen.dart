// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeTargetEncryptionIvgen({
  /// Specifies the hashing algorithm used for the initialization vector generation.
  required final pulumi.Input<String> hash,

  /// Sets the name of the initialization vector generator for the encryption.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hash': hash, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hash: pulumi.decodeInput(map['hash'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
