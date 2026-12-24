// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpaceSpaceSettingsCustomFileSystemEfsFileSystem({
  /// The ID of your Amazon EFS file system.
  required final pulumi.Input<String> fileSystemId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileSystemId': fileSystemId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
    );
  }
}
