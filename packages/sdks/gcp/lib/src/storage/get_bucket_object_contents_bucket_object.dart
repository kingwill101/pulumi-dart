// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketObjectContentsBucketObject({
  /// The content of the object.
  required final pulumi.Input<String> content,

  /// Base64 encoded version of the object content.
  /// Use this when dealing with binary data.
  required final pulumi.Input<String> contentBase64,

  /// Base64 encoded SHA512 checksum of file content.
  required final pulumi.Input<String> contentBase64sha512,

  /// Hex encoded SHA512 checksum of file content.
  required final pulumi.Input<String> contentHexsha512,

  /// [Content-Type](https://tools.ietf.org/html/rfc7231#section-3.1.1.5) of the object data.
  required final pulumi.Input<String> contentType,

  /// A url reference to download this object.
  required final pulumi.Input<String> mediaLink,

  /// The name of the object.
  required final pulumi.Input<String> name,

  /// A url reference to this object.
  required final pulumi.Input<String> selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': content,
      'contentBase64': contentBase64,
      'contentBase64sha512': contentBase64sha512,
      'contentHexsha512': contentHexsha512,
      'contentType': contentType,
      'mediaLink': mediaLink,
      'name': name,
      'selfLink': selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      contentBase64: pulumi.decodeInput(
        map['contentBase64'],
        pulumi.decodeString,
      ),
      contentBase64sha512: pulumi.decodeInput(
        map['contentBase64sha512'],
        pulumi.decodeString,
      ),
      contentHexsha512: pulumi.decodeInput(
        map['contentHexsha512'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
      mediaLink: pulumi.decodeInput(map['mediaLink'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
    );
  }
}
