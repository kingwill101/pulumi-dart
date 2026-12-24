// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schema for MSIX Package Dependencies properties.
class const MsixPackageDependenciesResponse({
  /// Name of package dependency.
  final pulumi.Input<String?>? dependencyName,

  /// Dependency version required.
  final pulumi.Input<String?>? minVersion,

  /// Name of dependency publisher.
  final pulumi.Input<String?>? publisher,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependencyName': ?dependencyName,
      'minVersion': ?minVersion,
      'publisher': ?publisher,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependencyName: pulumi.decodeOptionalInput(
        map['dependencyName'],
        pulumi.decodeString,
      ),
      minVersion: pulumi.decodeOptionalInput(
        map['minVersion'],
        pulumi.decodeString,
      ),
      publisher: pulumi.decodeOptionalInput(
        map['publisher'],
        pulumi.decodeString,
      ),
    );
  }
}
