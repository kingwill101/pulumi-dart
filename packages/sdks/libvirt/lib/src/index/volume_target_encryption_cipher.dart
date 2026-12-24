// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VolumeTargetEncryptionCipher({
  /// Specifies the hash algorithm used with the encryption cipher.
  required final pulumi.Input<String> hash,

  /// Defines the mode for the encryption cipher of the storage volume.
  required final pulumi.Input<String> mode,

  /// Sets the name of the encryption cipher for the storage volume.
  required final pulumi.Input<String> name,

  /// Sets the size of the encryption cipher for the storage volume.
  required final pulumi.Input<double> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hash': hash,
      'mode': mode,
      'name': name,
      'size': size,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hash: pulumi.decodeInput(map['hash'], pulumi.decodeString),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
    );
  }
}
