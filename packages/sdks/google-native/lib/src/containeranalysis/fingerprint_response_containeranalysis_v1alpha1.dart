// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A set of properties that uniquely identify a given Docker image.
class const FingerprintResponseContaineranalysisV1alpha1({
  /// The layer-id of the final layer in the Docker image's v1 representation. This field can be used as a filter in list requests.
  required final pulumi.Input<String> v1Name,

  /// The ordered list of v2 blobs that represent a given image.
  required final pulumi.Input<List<String>> v2Blob,

  /// The name of the image's v2 blobs computed via: [bottom] := v2_blobbottom := sha256(v2_blob[N] + " " + v2_name[N+1]) Only the name of the final blob is kept. This field can be used as a filter in list requests.
  required final pulumi.Input<String> v2Name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'v1Name': v1Name,
      'v2Blob': v2Blob,
      'v2Name': v2Name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      v1Name: pulumi.decodeInput(map['v1Name'], pulumi.decodeString),
      v2Blob: pulumi.decodeInput(
        map['v2Blob'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      v2Name: pulumi.decodeInput(map['v2Name'], pulumi.decodeString),
    );
  }
}
