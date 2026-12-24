// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Image resources.
class const ImageState({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// Can set the creator field with an internal user ID.
  final pulumi.Input<String?>? creator,

  /// An image binary data. Only needed when type is uploading a file.
  final pulumi.Input<String?>? file,

  /// Image file name.
  final pulumi.Input<String?>? filename,

  /// An optional custom unique identifier for your image.
  final pulumi.Input<String?>? imageId,

  /// User modifiable key-value store. Can be used for keeping references to another system of record for managing images. Metadata must not exceed 1024 bytes.
  final pulumi.Input<String?>? meta,

  /// User modifiable key-value store. Can use used for keeping references to another system of record for managing images.
  final pulumi.Input<String?>? metadata,

  /// Indicates whether the image requires a signature token for the access.
  final pulumi.Input<bool?>? requireSignedUrls,

  /// When the media item was uploaded.
  final pulumi.Input<String?>? uploaded,

  /// A URL to fetch an image from origin. Only needed when type is uploading from a URL.
  final pulumi.Input<String?>? url,

  /// Object specifying available variants for an image.
  final pulumi.Input<List<String>?>? variants,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'creator': ?creator,
      'file': ?file,
      'filename': ?filename,
      'imageId': ?imageId,
      'meta': ?meta,
      'metadata': ?metadata,
      'requireSignedUrls': ?requireSignedUrls,
      'uploaded': ?uploaded,
      'url': ?url,
      'variants': ?variants,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      creator: pulumi.decodeOptionalInput(map['creator'], pulumi.decodeString),
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      meta: pulumi.decodeOptionalInput(map['meta'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      requireSignedUrls: pulumi.decodeOptionalInput(
        map['requireSignedUrls'],
        pulumi.decodeBool,
      ),
      uploaded: pulumi.decodeOptionalInput(
        map['uploaded'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      variants: pulumi.decodeOptionalInput(
        map['variants'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
