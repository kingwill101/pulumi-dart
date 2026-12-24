// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Artifact describes a build product.
class const ArtifactContaineranalysisV1beta1({
  /// Hash or checksum value of a binary, or Docker Registry 2.0 digest of a container.
  final pulumi.Input<String?>? checksum,

  /// Artifact ID, if any; for container images, this will be a URL by digest like `gcr.io/projectID/imagename@sha256:123456`.
  final pulumi.Input<String?>? id,

  /// Related artifact names. This may be the path to a binary or jar file, or in the case of a container build, the name used to push the container image to Google Container Registry, as presented to `docker push`. Note that a single Artifact ID can have multiple names, for example if two tags are applied to one image.
  final pulumi.Input<List<String>?>? names,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'checksum': ?checksum, 'id': ?id, 'names': ?names};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      checksum: pulumi.decodeOptionalInput(
        map['checksum'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptionalInput(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
