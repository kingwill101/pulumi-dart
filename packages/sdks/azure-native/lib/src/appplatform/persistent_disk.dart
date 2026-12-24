// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Persistent disk payload
class const PersistentDisk({
  /// Mount path of the persistent disk
  final pulumi.Input<String?>? mountPath,

  /// Size of the persistent disk in GB
  final pulumi.Input<int?>? sizeInGB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mountPath': ?mountPath, 'sizeInGB': ?sizeInGB};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
      sizeInGB: pulumi.decodeOptionalInput(map['sizeInGB'], pulumi.decodeInt),
    );
  }
}
