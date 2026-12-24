// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repositories_repository.dart';

/// Result data returned by getRepositories.
class const GetRepositoriesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? nameFilter,
  final String? project,

  /// A list of all retrieved Artifact Registry repositories. Structure is defined below.
  final List<GetRepositoriesRepository>? repositories,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'nameFilter': ?nameFilter,
      'project': ?project,
      'repositories': ?switch (repositories) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoriesRepository,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      nameFilter: pulumi.decodeOptional(map['nameFilter'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositories: pulumi.decodeOptional(
        map['repositories'],
        (value) =>
            pulumi.decodeObjectList(value, GetRepositoriesRepository.fromMap),
      ),
    );
  }
}
