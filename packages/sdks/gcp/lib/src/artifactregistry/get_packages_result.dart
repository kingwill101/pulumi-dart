// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_packages_package.dart';

/// Result data returned by getPackages.
class const GetPackagesResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// A list of all retrieved Artifact Registry packages. Structure is defined below.
  final List<GetPackagesPackage>? packages,
  final String? project,
  final String? repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'location': ?location,
      'packages': ?switch (packages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetPackagesPackage, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'project': ?project,
      'repositoryId': ?repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      packages: pulumi.decodeOptional(
        map['packages'],
        (value) => pulumi.decodeObjectList(value, GetPackagesPackage.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
