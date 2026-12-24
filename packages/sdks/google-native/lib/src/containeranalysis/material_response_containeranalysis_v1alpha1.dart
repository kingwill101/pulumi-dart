// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Material is a material used in the generation of the provenance
class const MaterialResponseContaineranalysisV1alpha1({
  /// digest is a map from a hash algorithm (e.g. sha256) to the value in the material
  required final pulumi.Input<Map<String, String>> digest,

  /// uri is the uri of the material
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'digest': digest, 'uri': uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digest: pulumi.decodeInput(
        map['digest'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
