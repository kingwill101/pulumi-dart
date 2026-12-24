// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hash_response.dart';

/// Resource is an entity that can have metadata. E.g., a Docker image.
class const ResourceResponse({
  /// The hash of the resource content. E.g., the Docker digest.
  required final pulumi.Input<HashResponse> contentHash,

  /// The name of the resource. E.g., the name of a Docker image - "Debian".
  required final pulumi.Input<String> name,

  /// The unique URI of the resource. E.g., "https://gcr.io/project/image@sha256:foo" for a Docker image.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentHash':
          pulumi.Input.mapInputValue<HashResponse, Map<String, dynamic>>(
            contentHash,
            (value) => value.toMap(),
          ),
      'name': name,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentHash: pulumi.decodeObjectInput(
        map['contentHash'],
        HashResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
