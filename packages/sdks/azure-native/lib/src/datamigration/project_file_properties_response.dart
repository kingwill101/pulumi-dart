// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Base class for file properties.
class const ProjectFilePropertiesResponse({
  /// Optional File extension. If submitted it should not have a leading period and must match the extension from filePath.
  final pulumi.Input<String?>? extension,

  /// Relative path of this file resource. This property can be set when creating or updating the file resource.
  final pulumi.Input<String?>? filePath,

  /// Modification DateTime.
  required final pulumi.Input<String> lastModified,

  /// File content type. This property can be modified to reflect the file content type.
  final pulumi.Input<String?>? mediaType,

  /// File size.
  required final pulumi.Input<double> size,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extension': ?extension,
      'filePath': ?filePath,
      'lastModified': lastModified,
      'mediaType': ?mediaType,
      'size': size,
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
      lastModified: pulumi.decodeInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      mediaType: pulumi.decodeOptionalInput(
        map['mediaType'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
    );
  }
}
