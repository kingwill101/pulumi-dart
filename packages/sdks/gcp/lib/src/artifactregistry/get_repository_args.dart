// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_artifactregistry_get_repository_get_repository_args_doc}
/// Arguments for getRepository.
/// {@endtemplate}
/// {@macro pulumi_artifactregistry_get_repository_get_repository_args_doc}
class const GetRepositoryArgs({
  /// The location of the artifact registry repository. eg us-central1
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// The project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The last part of the repository name.
  required final pulumi.Input<String> repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'project': ?project,
      'repositoryId': repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
