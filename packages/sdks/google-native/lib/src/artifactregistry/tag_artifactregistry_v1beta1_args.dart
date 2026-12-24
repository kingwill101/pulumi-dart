// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_artifactregistry_v1beta1_tag_artifactregistry_v1beta1_args_doc}
/// The set of arguments for Tag.
/// {@endtemplate}
/// {@macro pulumi_artifactregistry_v1beta1_tag_artifactregistry_v1beta1_args_doc}
class const TagArtifactregistryV1beta1Args({
  final pulumi.Input<String?>? location,

  /// The name of the tag, for example: "projects/p1/locations/us-central1/repositories/repo1/packages/pkg1/tags/tag1". If the package part contains slashes, the slashes are escaped. The tag part can only have characters in [a-zA-Z0-9\-._~:@], anything else must be URL encoded.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> packageId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> repositoryId,

  /// The tag id to use for this repository.
  final pulumi.Input<String?>? tagId,

  /// The name of the version the tag refers to, for example: "projects/p1/locations/us-central1/repositories/repo1/packages/pkg1/versions/sha256:5243811" If the package or version ID parts contain slashes, the slashes are escaped.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'packageId': packageId,
      'project': ?project,
      'repositoryId': repositoryId,
      'tagId': ?tagId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      packageId: pulumi.decodeInput(map['packageId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      tagId: pulumi.decodeOptionalInput(map['tagId'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
