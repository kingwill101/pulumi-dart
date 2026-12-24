// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_response.dart';

/// User signature.
class const SignatureResponse({
  /// Optional. An image of the user's signature.
  required final pulumi.Input<ImageResponse> image,

  /// Optional. Metadata associated with the user's signature. For example, the user's name or the user's title.
  required final pulumi.Input<Map<String, String>> metadata,

  /// Optional. Timestamp of the signature.
  required final pulumi.Input<String> signatureTime,

  /// User's UUID provided by the client.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image': pulumi.Input.mapInputValue<ImageResponse, Map<String, dynamic>>(
        image,
        (value) => value.toMap(),
      ),
      'metadata': metadata,
      'signatureTime': signatureTime,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeObjectInput(map['image'], ImageResponse.fromMap),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      signatureTime: pulumi.decodeInput(
        map['signatureTime'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
