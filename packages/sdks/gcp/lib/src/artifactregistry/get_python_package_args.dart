// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_artifactregistry_get_python_package_get_python_package_args_doc}
/// Arguments for getPythonPackage.
/// {@endtemplate}
/// {@macro pulumi_artifactregistry_get_python_package_get_python_package_args_doc}
class const GetPythonPackageArgs({
  /// The location of the Artifact Registry repository.
  required final pulumi.Input<String> location,

  /// The name of the package to fetch. Can optionally include a specific version (e.g., `my_pkg:1.2.3`). If no version is provided, the latest version is used.
  required final pulumi.Input<String> packageName,

  /// The ID of the project that owns the repository. If not provided, the provider-level project is used.
  final pulumi.Input<String?>? project,

  /// The ID of the repository containing the Python package.
  required final pulumi.Input<String> repositoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'packageName': packageName,
      'project': ?project,
      'repositoryId': repositoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      packageName: pulumi.decodeInput(map['packageName'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
