// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_image_image_args_doc}
/// The set of arguments for Image.
/// {@endtemplate}
/// {@macro pulumi_index_image_image_args_doc}
class const ImageArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// Can set the creator field with an internal user ID.
  final pulumi.Input<String?>? creator,

  /// An image binary data. Only needed when type is uploading a file.
  final pulumi.Input<String?>? file,

  /// An optional custom unique identifier for your image.
  required final pulumi.Input<String> imageId,

  /// User modifiable key-value store. Can use used for keeping references to another system of record for managing images.
  final pulumi.Input<String?>? metadata,

  /// Indicates whether the image requires a signature token for the access.
  final pulumi.Input<bool?>? requireSignedUrls,

  /// A URL to fetch an image from origin. Only needed when type is uploading from a URL.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'creator': ?creator,
      'file': ?file,
      'imageId': imageId,
      'metadata': ?metadata,
      'requireSignedUrls': ?requireSignedUrls,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      creator: pulumi.decodeOptionalInput(map['creator'], pulumi.decodeString),
      file: pulumi.decodeOptionalInput(map['file'], pulumi.decodeString),
      imageId: pulumi.decodeInput(map['imageId'], pulumi.decodeString),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        pulumi.decodeString,
      ),
      requireSignedUrls: pulumi.decodeOptionalInput(
        map['requireSignedUrls'],
        pulumi.decodeBool,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
