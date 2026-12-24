// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The location of azure blobFS dataset.
class const AzureBlobFSLocationResponse({
  /// Specify the file name of dataset. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileName,

  /// Specify the fileSystem of azure blobFS. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? fileSystem,

  /// Specify the folder path of dataset. Type: string (or Expression with resultType string)
  final pulumi.Input<dynamic>? folderPath,

  /// Type of dataset storage location.
  /// Expected value is 'AzureBlobFSLocation'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileName': ?fileName,
      'fileSystem': ?fileSystem,
      'folderPath': ?folderPath,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileName: pulumi.decodeOptionalInput(map['fileName'], (value) => value),
      fileSystem: pulumi.decodeOptionalInput(
        map['fileSystem'],
        (value) => value,
      ),
      folderPath: pulumi.decodeOptionalInput(
        map['folderPath'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
