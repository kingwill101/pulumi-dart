// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceTaskSpecContainerSpecSecret({
  /// Represents the file GID. Defaults to `0`
  final pulumi.Input<String?>? fileGid,

  /// Represents represents the FileMode of the file. Defaults to `0o444`
  final pulumi.Input<int?>? fileMode,

  /// Represents the final filename in the filesystem
  required final pulumi.Input<String> fileName,

  /// Represents the file UID. Defaults to `0`
  final pulumi.Input<String?>? fileUid,

  /// ID of the specific secret that we're referencing
  required final pulumi.Input<String> secretId,

  /// Name of the secret that this references, but this is just provided for lookup/display purposes. The config in the reference will be identified by its ID
  final pulumi.Input<String?>? secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileGid': ?fileGid,
      'fileMode': ?fileMode,
      'fileName': fileName,
      'fileUid': ?fileUid,
      'secretId': secretId,
      'secretName': ?secretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileGid: pulumi.decodeOptionalInput(map['fileGid'], pulumi.decodeString),
      fileMode: pulumi.decodeOptionalInput(map['fileMode'], pulumi.decodeInt),
      fileName: pulumi.decodeInput(map['fileName'], pulumi.decodeString),
      fileUid: pulumi.decodeOptionalInput(map['fileUid'], pulumi.decodeString),
      secretId: pulumi.decodeInput(map['secretId'], pulumi.decodeString),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
    );
  }
}
