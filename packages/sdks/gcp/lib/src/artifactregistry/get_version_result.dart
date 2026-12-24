// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_version_related_tag.dart';

/// Result data returned by getVersion.
class const GetVersionResult({
  /// Client specified annotations.
  final Map<String, String>? annotations,

  /// The time, as a RFC 3339 string, this package was created.
  final String? createTime,

  /// Description of the version, as specified in its metadata.
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// The name of the version, for example: `projects/p1/locations/us-central1/repositories/repo1/packages/pkg1/versions/version1`. If the package part contains slashes, the slashes are escaped.
  final String? name,
  final String? packageName,
  final String? project,

  /// A list of related tags. Will contain up to 100 tags that reference this version.
  final List<GetVersionRelatedTag>? relatedTags,
  final String? repositoryId,

  /// The time, as a RFC 3339 string, this package was last updated. This includes publishing a new version of the package.
  final String? updateTime,
  final String? versionName,
  final String? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'description': ?description,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'packageName': ?packageName,
      'project': ?project,
      'relatedTags': ?switch (relatedTags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVersionRelatedTag, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'repositoryId': ?repositoryId,
      'updateTime': ?updateTime,
      'versionName': ?versionName,
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      packageName: pulumi.decodeOptional(
        map['packageName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      relatedTags: pulumi.decodeOptional(
        map['relatedTags'],
        (value) => pulumi.decodeObjectList(value, GetVersionRelatedTag.fromMap),
      ),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      versionName: pulumi.decodeOptional(
        map['versionName'],
        pulumi.decodeString,
      ),
      view: pulumi.decodeOptional(map['view'], pulumi.decodeString),
    );
  }
}
