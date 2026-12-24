// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The collection of artifacts that influenced the build including sources, dependencies, build tools, base images, and so on.
class const GoogleDevtoolsContaineranalysisV1alpha1SlsaProvenanceZeroTwoSlsaMaterialResponse({
  /// Collection of cryptographic digests for the contents of this artifact.
  required final pulumi.Input<Map<String, String>> digest,

  /// The method by which this artifact was referenced during the build.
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
