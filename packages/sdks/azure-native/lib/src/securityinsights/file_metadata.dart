// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a file.
class const FileMetadata({
  /// The format of the file
  final pulumi.Input<dynamic>? fileFormat,

  /// The name of the file.
  final pulumi.Input<String?>? fileName,

  /// The size of the file.
  final pulumi.Input<int?>? fileSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileFormat': ?fileFormat,
      'fileName': ?fileName,
      'fileSize': ?fileSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileFormat: pulumi.decodeOptionalInput(
        map['fileFormat'],
        (value) => value,
      ),
      fileName: pulumi.decodeOptionalInput(
        map['fileName'],
        pulumi.decodeString,
      ),
      fileSize: pulumi.decodeOptionalInput(map['fileSize'], pulumi.decodeInt),
    );
  }
}
