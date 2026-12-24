// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hash_response_containeranalysis_v1beta1.dart';

/// An entity that can have metadata. For example, a Docker image.
class const ResourceResponseContaineranalysisV1beta1({
  /// Deprecated, do not use. Use uri instead. The hash of the resource content. For example, the Docker digest.
  required final pulumi.Input<HashResponseContaineranalysisV1beta1> contentHash,

  /// Deprecated, do not use. Use uri instead. The name of the resource. For example, the name of a Docker image - "Debian".
  required final pulumi.Input<String> name,

  /// The unique URI of the resource. For example, `https://gcr.io/project/image@sha256:foo` for a Docker image.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentHash':
          pulumi.Input.mapInputValue<
            HashResponseContaineranalysisV1beta1,
            Map<String, dynamic>
          >(contentHash, (value) => value.toMap()),
      'name': name,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentHash: pulumi.decodeObjectInput(
        map['contentHash'],
        HashResponseContaineranalysisV1beta1.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
