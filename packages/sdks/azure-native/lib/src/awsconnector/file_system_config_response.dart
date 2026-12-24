// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of FileSystemConfig
class const FileSystemConfigResponse({
  /// The Amazon Resource Name (ARN) of the Amazon EFS access point that provides access to the file system.
  final pulumi.Input<String?>? arn,

  /// The path where the function can access the file system, starting with ``/mnt/``.
  final pulumi.Input<String?>? localMountPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'arn': ?arn, 'localMountPath': ?localMountPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      localMountPath: pulumi.decodeOptionalInput(
        map['localMountPath'],
        pulumi.decodeString,
      ),
    );
  }
}
