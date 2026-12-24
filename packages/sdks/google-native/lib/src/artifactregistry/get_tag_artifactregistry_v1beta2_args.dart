// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_artifactregistry_v1beta2_get_tag_artifactregistry_v1beta2_args_doc}
/// Arguments for getTag.
/// {@endtemplate}
/// {@macro pulumi_artifactregistry_v1beta2_get_tag_artifactregistry_v1beta2_args_doc}
class const GetTagArtifactregistryV1beta2Args({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> packageId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> repositoryId,
  required final pulumi.Input<String> tagId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'packageId': packageId,
      'project': ?project,
      'repositoryId': repositoryId,
      'tagId': tagId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      packageId: pulumi.decodeInput(map['packageId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      tagId: pulumi.decodeInput(map['tagId'], pulumi.decodeString),
    );
  }
}
