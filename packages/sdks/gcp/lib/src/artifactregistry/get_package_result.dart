// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPackage.
class const GetPackageResult({
  /// Client specified annotations.
  final Map<String, String>? annotations,

  /// The time, as a RFC 3339 string, this package was created.
  final String? createTime,

  /// The display name of the package.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? name,
  final String? project,
  final String? repositoryId,

  /// The time, as a RFC 3339 string, this package was last updated. This includes publishing a new version of the package.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'createTime': ?createTime,
      'displayName': ?displayName,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'repositoryId': ?repositoryId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
