// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hash.dart';

/// Resource is an entity that can have metadata. E.g., a Docker image.
class const ResourceType({
  /// The hash of the resource content. E.g., the Docker digest.
  final pulumi.Input<Hash?>? contentHash,

  /// The name of the resource. E.g., the name of a Docker image - "Debian".
  final pulumi.Input<String?>? name,

  /// The unique URI of the resource. E.g., "https://gcr.io/project/image@sha256:foo" for a Docker image.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentHash':
          ?pulumi.Input.mapOptionalInputValue<Hash, Map<String, dynamic>>(
            contentHash,
            (value) => value.toMap(),
          ),
      'name': ?name,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentHash: pulumi.decodeOptionalObjectInput(
        map['contentHash'],
        Hash.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
