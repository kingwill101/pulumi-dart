// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PoolDiskEncryption({
  /// On Linux pool, only \"TemporaryDisk\" is supported; on Windows pool, \"OsDisk\" and \"TemporaryDisk\" must be specified.
  required final pulumi.Input<String> diskEncryptionTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'diskEncryptionTarget': diskEncryptionTarget};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskEncryptionTarget: pulumi.decodeInput(
        map['diskEncryptionTarget'],
        pulumi.decodeString,
      ),
    );
  }
}
