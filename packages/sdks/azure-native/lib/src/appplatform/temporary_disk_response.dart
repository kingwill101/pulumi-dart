// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Temporary disk payload
class TemporaryDiskResponse {
  /// Mount path of the temporary disk
  final pulumi.Input<String?>? mountPath;

  /// Size of the temporary disk in GB
  final pulumi.Input<int?>? sizeInGB;

  /// Creates a new [TemporaryDiskResponse].
  /// [mountPath] Mount path of the temporary disk
  /// [sizeInGB] Size of the temporary disk in GB
  new({pulumi.Input<String?>? mountPath, this.sizeInGB})
    : mountPath = mountPath ?? pulumi.Input.fromValue('/tmp');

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
