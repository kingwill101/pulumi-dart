// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getImage.
class const GetImageResult({
  /// Account identifier tag.
  final String? accountId,

  /// Can set the creator field with an internal user ID.
  final String? creator,

  /// Image file name.
  final String? filename,

  /// Image unique identifier.
  final String? id,

  /// Image unique identifier.
  final String? imageId,

  /// User modifiable key-value store. Can be used for keeping references to another system of record for managing images. Metadata must not exceed 1024 bytes.
  final String? meta,

  /// Indicates whether the image can be a accessed only using it's UID. If set to true, a signed token needs to be generated with a signing key to view the image.
  final bool? requireSignedUrls,

  /// When the media item was uploaded.
  final String? uploaded,

  /// Object specifying available variants for an image.
  final List<String>? variants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'creator': ?creator,
      'filename': ?filename,
      'id': ?id,
      'imageId': ?imageId,
      'meta': ?meta,
      'requireSignedUrls': ?requireSignedUrls,
      'uploaded': ?uploaded,
      'variants': ?variants,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      filename: pulumi.decodeOptional(map['filename'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageId: pulumi.decodeOptional(map['imageId'], pulumi.decodeString),
      meta: pulumi.decodeOptional(map['meta'], pulumi.decodeString),
      requireSignedUrls: pulumi.decodeOptional(
        map['requireSignedUrls'],
        pulumi.decodeBool,
      ),
      uploaded: pulumi.decodeOptional(map['uploaded'], pulumi.decodeString),
      variants: pulumi.decodeOptional(
        map['variants'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
