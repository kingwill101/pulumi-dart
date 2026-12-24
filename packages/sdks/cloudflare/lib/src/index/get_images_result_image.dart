// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetImagesResultImage({
  /// Can set the creator field with an internal user ID.
  required final pulumi.Input<String> creator,

  /// Image file name.
  required final pulumi.Input<String> filename,

  /// Image unique identifier.
  required final pulumi.Input<String> id,

  /// User modifiable key-value store. Can be used for keeping references to another system of record for managing images. Metadata must not exceed 1024 bytes.
  required final pulumi.Input<String> meta,

  /// Indicates whether the image can be a accessed only using it's UID. If set to true, a signed token needs to be generated with a signing key to view the image.
  required final pulumi.Input<bool> requireSignedUrls,

  /// When the media item was uploaded.
  required final pulumi.Input<String> uploaded,

  /// Object specifying available variants for an image.
  required final pulumi.Input<List<String>> variants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creator': creator,
      'filename': filename,
      'id': id,
      'meta': meta,
      'requireSignedUrls': requireSignedUrls,
      'uploaded': uploaded,
      'variants': variants,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creator: pulumi.decodeInput(map['creator'], pulumi.decodeString),
      filename: pulumi.decodeInput(map['filename'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      meta: pulumi.decodeInput(map['meta'], pulumi.decodeString),
      requireSignedUrls: pulumi.decodeInput(
        map['requireSignedUrls'],
        pulumi.decodeBool,
      ),
      uploaded: pulumi.decodeInput(map['uploaded'], pulumi.decodeString),
      variants: pulumi.decodeInput(
        map['variants'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
