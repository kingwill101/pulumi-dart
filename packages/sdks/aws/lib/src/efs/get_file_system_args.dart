// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_efs_get_file_system_get_file_system_args_doc}
/// Arguments for getFileSystem.
/// {@endtemplate}
/// {@macro pulumi_efs_get_file_system_get_file_system_args_doc}
class const GetFileSystemArgs({
  /// Restricts the list to the file system with this creation token.
  final pulumi.Input<String?>? creationToken,

  /// ID that identifies the file system (e.g., fs-ccfc0d65).
  final pulumi.Input<String?>? fileSystemId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Restricts the list to the file system with these tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationToken': ?creationToken,
      'fileSystemId': ?fileSystemId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationToken: pulumi.decodeOptionalInput(
        map['creationToken'],
        pulumi.decodeString,
      ),
      fileSystemId: pulumi.decodeOptionalInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
