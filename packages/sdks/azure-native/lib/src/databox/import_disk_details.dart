// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Import disk details
class const ImportDiskDetails({
  /// BitLocker key used to encrypt the disk.
  required final pulumi.Input<String> bitLockerKey,

  /// The relative path of the manifest file on the disk.
  required final pulumi.Input<String> manifestFile,

  /// The Base16-encoded MD5 hash of the manifest file on the disk.
  required final pulumi.Input<String> manifestHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bitLockerKey': bitLockerKey,
      'manifestFile': manifestFile,
      'manifestHash': manifestHash,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bitLockerKey: pulumi.decodeInput(
        map['bitLockerKey'],
        pulumi.decodeString,
      ),
      manifestFile: pulumi.decodeInput(
        map['manifestFile'],
        pulumi.decodeString,
      ),
      manifestHash: pulumi.decodeInput(
        map['manifestHash'],
        pulumi.decodeString,
      ),
    );
  }
}
