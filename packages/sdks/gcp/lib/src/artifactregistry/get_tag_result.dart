// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTag.
class const GetTagResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// The name of the tag, for example: `projects/p1/locations/us-central1/repositories/repo1/packages/pkg1/tags/tag1`. If the package part contains slashes, the slashes are escaped.
  final String? name,
  final String? packageName,
  final String? project,
  final String? repositoryId,
  final String? tagName,

  /// The version of the tag.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'packageName': ?packageName,
      'project': ?project,
      'repositoryId': ?repositoryId,
      'tagName': ?tagName,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packageName: pulumi.decodeOptional(
        map['packageName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      tagName: pulumi.decodeOptional(map['tagName'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
