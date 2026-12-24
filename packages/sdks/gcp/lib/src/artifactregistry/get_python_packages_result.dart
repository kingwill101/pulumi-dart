// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_python_packages_python_package.dart';

/// Result data returned by getPythonPackages.
class const GetPythonPackagesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? project,

  /// A list of all retrieved Artifact Registry Python packages. Structure is defined below.
  final List<GetPythonPackagesPythonPackage>? pythonPackages,
  final String? repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'project': ?project,
      'pythonPackages': ?switch (pythonPackages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetPythonPackagesPythonPackage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'repositoryId': ?repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pythonPackages: pulumi.decodeOptional(
        map['pythonPackages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetPythonPackagesPythonPackage.fromMap,
        ),
      ),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
