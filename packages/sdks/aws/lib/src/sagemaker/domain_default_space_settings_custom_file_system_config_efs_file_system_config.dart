// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDefaultSpaceSettingsCustomFileSystemConfigEfsFileSystemConfig({
  /// The ID of your Amazon EFS file system.
  required final pulumi.Input<String> fileSystemId,

  /// The path to the file system directory that is accessible in Amazon SageMaker AI Studio. Permitted users can access only this directory and below.
  required final pulumi.Input<String> fileSystemPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemId': fileSystemId,
      'fileSystemPath': fileSystemPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      fileSystemPath: pulumi.decodeInput(
        map['fileSystemPath'],
        pulumi.decodeString,
      ),
    );
  }
}
