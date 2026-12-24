// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecContainerSpecConfig({
  /// ID of the specific config that we're referencing
  required final pulumi.Input<String> configId,

  /// Name of the config that this references, but this is just provided for lookup/display purposes. The config in the reference will be identified by its ID
  final pulumi.Input<String?>? configName,

  /// Represents the file GID. Defaults to `0`.
  final pulumi.Input<String?>? fileGid,

  /// Represents represents the FileMode of the file. Defaults to `0o444`.
  final pulumi.Input<int?>? fileMode,

  /// Represents the final filename in the filesystem
  required final pulumi.Input<String> fileName,

  /// Represents the file UID. Defaults to `0`.
  final pulumi.Input<String?>? fileUid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configId': configId,
      'configName': ?configName,
      'fileGid': ?fileGid,
      'fileMode': ?fileMode,
      'fileName': fileName,
      'fileUid': ?fileUid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configId: pulumi.decodeInput(map['configId'], pulumi.decodeString),
      configName: pulumi.decodeOptionalInput(
        map['configName'],
        pulumi.decodeString,
      ),
      fileGid: pulumi.decodeOptionalInput(map['fileGid'], pulumi.decodeString),
      fileMode: pulumi.decodeOptionalInput(map['fileMode'], pulumi.decodeInt),
      fileName: pulumi.decodeInput(map['fileName'], pulumi.decodeString),
      fileUid: pulumi.decodeOptionalInput(map['fileUid'], pulumi.decodeString),
    );
  }
}
