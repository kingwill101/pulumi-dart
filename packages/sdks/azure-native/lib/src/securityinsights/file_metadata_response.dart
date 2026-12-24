// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a file.
class const FileMetadataResponse({
  /// Indicates whether the file was deleted from the storage account.
  required final pulumi.Input<String> deleteStatus,

  /// A URI with a valid SAS token to allow uploading / downloading the file.
  required final pulumi.Input<String> fileContentUri,

  /// The format of the file
  final pulumi.Input<String?>? fileFormat,

  /// The name of the file.
  final pulumi.Input<String?>? fileName,

  /// The size of the file.
  final pulumi.Input<int?>? fileSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteStatus': deleteStatus,
      'fileContentUri': fileContentUri,
      'fileFormat': ?fileFormat,
      'fileName': ?fileName,
      'fileSize': ?fileSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteStatus: pulumi.decodeInput(
        map['deleteStatus'],
        pulumi.decodeString,
      ),
      fileContentUri: pulumi.decodeInput(
        map['fileContentUri'],
        pulumi.decodeString,
      ),
      fileFormat: pulumi.decodeOptionalInput(
        map['fileFormat'],
        pulumi.decodeString,
      ),
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      fileSize: pulumi.decodeOptionalInput(map['fileSize'], pulumi.decodeInt),
    );
  }
}
