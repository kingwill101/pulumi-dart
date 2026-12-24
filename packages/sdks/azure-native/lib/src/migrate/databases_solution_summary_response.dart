// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Class representing the databases solution summary.
class const DatabasesSolutionSummaryResponse({
  /// Gets or sets the count of database instances assessed.
  final pulumi.Input<int?>? databaseInstancesAssessedCount,

  /// Gets or sets the count of databases assessed.
  final pulumi.Input<int?>? databasesAssessedCount,

  /// Gets the Instance type.
  /// Expected value is 'Databases'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the count of databases ready for migration.
  final pulumi.Input<int?>? migrationReadyCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseInstancesAssessedCount': ?databaseInstancesAssessedCount,
      'databasesAssessedCount': ?databasesAssessedCount,
      'instanceType': instanceType,
      'migrationReadyCount': ?migrationReadyCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseInstancesAssessedCount: pulumi.decodeOptionalInput(
        map['databaseInstancesAssessedCount'],
        pulumi.decodeInt,
      ),
      databasesAssessedCount: pulumi.decodeOptionalInput(
        map['databasesAssessedCount'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      migrationReadyCount: pulumi.decodeOptionalInput(
        map['migrationReadyCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
