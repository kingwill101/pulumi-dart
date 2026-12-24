// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_versions_version.dart';

/// Result data returned by getVersions.
class const GetVersionsResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? packageName,
  final String? project,
  final String? repositoryId,

  /// A list of all retrieved Artifact Registry versions. Structure is defined below.
  final List<GetVersionsVersion>? versions,
  final String? view,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'location': ?location,
      'packageName': ?packageName,
      'project': ?project,
      'repositoryId': ?repositoryId,
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetVersionsVersion, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'view': ?view,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      packageName: pulumi.decodeOptional(
        map['packageName'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) => pulumi.decodeObjectList(value, GetVersionsVersion.fromMap),
      ),
      view: pulumi.decodeOptional(map['view'], pulumi.decodeString),
    );
  }
}
