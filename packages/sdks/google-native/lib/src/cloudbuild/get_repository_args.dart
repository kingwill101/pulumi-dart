// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudbuild_v2_get_repository_args_doc}
/// Arguments for getRepository.
/// {@endtemplate}
/// {@macro pulumi_cloudbuild_v2_get_repository_args_doc}
class const GetRepositoryArgs({
  required final pulumi.Input<String> connectionId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': connectionId,
      'location': location,
      'project': ?project,
      'repositoryId': repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
