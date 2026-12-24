// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of properties that uniquely identify a given Docker image.
class const FingerprintContaineranalysisV1beta1({
  /// The layer ID of the final layer in the Docker image's v1 representation.
  required final pulumi.Input<String> v1Name,

  /// The ordered list of v2 blobs that represent a given image.
  required final pulumi.Input<List<String>> v2Blob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'v1Name': v1Name, 'v2Blob': v2Blob};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      v1Name: pulumi.decodeInput(map['v1Name'], pulumi.decodeString),
      v2Blob: pulumi.decodeInput(
        map['v2Blob'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
