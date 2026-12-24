// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The object representing the state of the migration between the backup policies.
class const BackupPolicyMigrationStateResponse({
  /// Time at which the backup policy migration started (ISO-8601 format).
  final pulumi.Input<String?>? startTime,

  /// Describes the status of migration between backup policy types.
  final pulumi.Input<String?>? status,

  /// Describes the target backup policy type of the backup policy migration.
  final pulumi.Input<String?>? targetType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startTime': ?startTime,
      'status': ?status,
      'targetType': ?targetType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      targetType: pulumi.decodeOptionalInput(
        map['targetType'],
        pulumi.decodeString,
      ),
    );
  }
}
