// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_healthcare_v1beta1.dart';

/// User signature.
class const SignatureHealthcareV1beta1({
  /// Optional. An image of the user's signature.
  final pulumi.Input<ImageHealthcareV1beta1?>? image,

  /// Optional. Metadata associated with the user's signature. For example, the user's name or the user's title.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Optional. Timestamp of the signature.
  final pulumi.Input<String?>? signatureTime,

  /// User's UUID provided by the client.
  required final pulumi.Input<String> userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ImageHealthcareV1beta1,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'metadata': ?metadata,
      'signatureTime': ?signatureTime,
      'userId': userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ImageHealthcareV1beta1.fromMap,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      signatureTime: pulumi.decodeOptionalInput(
        map['signatureTime'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeInput(map['userId'], pulumi.decodeString),
    );
  }
}
