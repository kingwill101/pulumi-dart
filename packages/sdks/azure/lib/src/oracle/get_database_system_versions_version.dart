// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDatabaseSystemVersionsVersion({
  /// Indicates if this version of the Oracle Database software is the latest version for a release.
  required final pulumi.Input<bool> latestVersion,

  /// The name of the Oracle Database version.
  required final pulumi.Input<String> name,

  /// Indicates if this version of the Oracle Database software supports pluggable databases.
  required final pulumi.Input<bool> pluggableDatabaseSupported,

  /// The value of the Oracle Database version.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latestVersion': latestVersion,
      'name': name,
      'pluggableDatabaseSupported': pluggableDatabaseSupported,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latestVersion: pulumi.decodeInput(
        map['latestVersion'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      pluggableDatabaseSupported: pulumi.decodeInput(
        map['pluggableDatabaseSupported'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
