// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_npm_packages_npm_package.dart';

/// Result data returned by getNpmPackages.
class const GetNpmPackagesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,

  /// A list of all retrieved Artifact Registry Npm packages. Structure is defined below.
  final List<GetNpmPackagesNpmPackage>? npmPackages,
  final String? project,
  final String? repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'npmPackages': ?switch (npmPackages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNpmPackagesNpmPackage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'repositoryId': ?repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      npmPackages: pulumi.decodeOptional(
        map['npmPackages'],
        (value) =>
            pulumi.decodeObjectList(value, GetNpmPackagesNpmPackage.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
