// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getImageUploadUrlForEntityType.
class const GetImageUploadUrlForEntityTypeResult({
  /// Content URL for the image blob.
  final String? contentUrl,

  /// Whether image exists already.
  final bool? imageExists,

  /// Relative path of the image.
  final String? relativePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentUrl': ?contentUrl,
      'imageExists': ?imageExists,
      'relativePath': ?relativePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentUrl: pulumi.decodeOptional(map['contentUrl'], pulumi.decodeString),
      imageExists: pulumi.decodeOptional(map['imageExists'], pulumi.decodeBool),
      relativePath: pulumi.decodeOptional(
        map['relativePath'],
        pulumi.decodeString,
      ),
    );
  }
}
