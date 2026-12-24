// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RepositoryAssociationS3RepositoryDetailCodeArtifact({
  final pulumi.Input<String?>? buildArtifactsObjectKey,
  final pulumi.Input<String?>? sourceCodeArtifactsObjectKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildArtifactsObjectKey': ?buildArtifactsObjectKey,
      'sourceCodeArtifactsObjectKey': ?sourceCodeArtifactsObjectKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildArtifactsObjectKey: pulumi.decodeOptionalInput(
        map['buildArtifactsObjectKey'],
        pulumi.decodeString,
      ),
      sourceCodeArtifactsObjectKey: pulumi.decodeOptionalInput(
        map['sourceCodeArtifactsObjectKey'],
        pulumi.decodeString,
      ),
    );
  }
}
