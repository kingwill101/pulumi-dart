// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_artifactregistry_get_packages_get_packages_args_doc}
/// Arguments for getPackages.
/// {@endtemplate}
/// {@macro pulumi_artifactregistry_get_packages_get_packages_args_doc}
class const GetPackagesArgs({
  /// An expression for filtering the results of the request. Filter rules are case insensitive. The fields eligible for filtering are `name` and `annotations`. Further information can be found in the [REST API](https://cloud.google.com/artifact-registry/docs/reference/rest/v1/projects.locations.repositories.packages/list#query-parameters).
  final pulumi.Input<String?>? filter,

  /// The location of the Artifact Registry repository.
  required final pulumi.Input<String> location,

  /// The project ID in which the resource belongs. If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The last part of the repository name to fetch from.
  required final pulumi.Input<String> repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'location': location,
      'project': ?project,
      'repositoryId': repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptionalInput(map['filter'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
