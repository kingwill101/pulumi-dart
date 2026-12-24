// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRemoteImage.
class const GetRemoteImageResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of the Docker image, including any tags or SHA256 repo digests.
  final String? name,

  /// The image sha256 digest in the form of `repo[:tag]@sha256:&lt;hash&gt;`. It may be empty in the edge case where the local image was pulled from a repo, tagged locally, and then referred to in the data source by that local name/tag.
  final String? repoDigest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'repoDigest': ?repoDigest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      repoDigest: pulumi.decodeOptional(map['repoDigest'], pulumi.decodeString),
    );
  }
}
