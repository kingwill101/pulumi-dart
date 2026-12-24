// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration values for periodic mode backup
class const PeriodicModePropertiesResponse({
  /// An integer representing the interval in minutes between two backups
  final pulumi.Input<int?>? backupIntervalInMinutes,

  /// An integer representing the time (in hours) that each backup is retained
  final pulumi.Input<int?>? backupRetentionIntervalInHours,

  /// Enum to indicate type of backup residency
  final pulumi.Input<String?>? backupStorageRedundancy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupIntervalInMinutes': ?backupIntervalInMinutes,
      'backupRetentionIntervalInHours': ?backupRetentionIntervalInHours,
      'backupStorageRedundancy': ?backupStorageRedundancy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupIntervalInMinutes: pulumi.decodeOptionalInput(
        map['backupIntervalInMinutes'],
        pulumi.decodeInt,
      ),
      backupRetentionIntervalInHours: pulumi.decodeOptionalInput(
        map['backupRetentionIntervalInHours'],
        pulumi.decodeInt,
      ),
      backupStorageRedundancy: pulumi.decodeOptionalInput(
        map['backupStorageRedundancy'],
        pulumi.decodeString,
      ),
    );
  }
}
