// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegistryImage.
class const GetRegistryImageResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// If `true`, the verification of TLS certificates of the server/registry is disabled. Defaults to `false`
  final bool? insecureSkipVerify,

  /// The name of the Docker image, including any tags. e.g. `alpine:latest`. You can also specify a digest, e.g. `nginx:1.28.0@sha256:eaa7e36decc3421fc04478c586dfea0d931cebe47d5bc0b15d758a32ba51126f`.
  final String? name,

  /// The content digest of the image, as stored in the registry.
  final String? sha256Digest,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'insecureSkipVerify': ?insecureSkipVerify,
      'name': ?name,
      'sha256Digest': ?sha256Digest,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      insecureSkipVerify: pulumi.decodeOptional(
        map['insecureSkipVerify'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sha256Digest: pulumi.decodeOptional(
        map['sha256Digest'],
        pulumi.decodeString,
      ),
    );
  }
}
