// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Base class for file properties.
class const ProjectFileProperties({
  /// Optional File extension. If submitted it should not have a leading period and must match the extension from filePath.
  final pulumi.Input<String?>? extension,

  /// Relative path of this file resource. This property can be set when creating or updating the file resource.
  final pulumi.Input<String?>? filePath,

  /// File content type. This property can be modified to reflect the file content type.
  final pulumi.Input<String?>? mediaType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extension': ?extension,
      'filePath': ?filePath,
      'mediaType': ?mediaType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extension: pulumi.decodeOptionalInput(
        map['extension'],
        pulumi.decodeString,
      ),
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
      mediaType: pulumi.decodeOptionalInput(
        map['mediaType'],
        pulumi.decodeString,
      ),
    );
  }
}
