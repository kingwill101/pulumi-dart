// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_artifactregistry_get_tag_get_tag_args_doc}
/// Arguments for getTag.
/// {@endtemplate}
/// {@macro pulumi_artifactregistry_get_tag_get_tag_args_doc}
class const GetTagArgs({
  /// The location of the artifact registry.
  required final pulumi.Input<String> location,

  /// The name of the package.
  required final pulumi.Input<String> packageName,

  /// The project ID in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The last part of the repository name to fetch from.
  required final pulumi.Input<String> repositoryId,

  /// The name of the tag.
  required final pulumi.Input<String> tagName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'packageName': packageName,
      'project': ?project,
      'repositoryId': repositoryId,
      'tagName': tagName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      packageName: pulumi.decodeInput(map['packageName'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      tagName: pulumi.decodeInput(map['tagName'], pulumi.decodeString),
    );
  }
}
