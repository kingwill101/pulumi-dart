// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRegistryRepository.
class const GetRegistryRepositoryResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? project,
  final String? region,

  /// The URL at which the repository can be accessed.
  final String? repositoryUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'project': ?project,
      'region': ?region,
      'repositoryUrl': ?repositoryUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      repositoryUrl: pulumi.decodeOptional(
        map['repositoryUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
