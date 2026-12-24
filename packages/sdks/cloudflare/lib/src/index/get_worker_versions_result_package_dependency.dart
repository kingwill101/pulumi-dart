// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWorkerVersionsResultPackageDependency({
  /// The exact version that was resolved and installed by the package manager.
  required final pulumi.Input<String> installedVersion,

  /// The npm package name.
  required final pulumi.Input<String> name,

  /// The version constraint as written in package.json.
  required final pulumi.Input<String> packageJsonVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'installedVersion': installedVersion,
      'name': name,
      'packageJsonVersion': packageJsonVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      installedVersion: pulumi.decodeInput(
        map['installedVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      packageJsonVersion: pulumi.decodeInput(
        map['packageJsonVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
