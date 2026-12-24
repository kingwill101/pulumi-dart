// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autonomous_database_source_configuration_clone_to_refreshable.dart';
import 'autonomous_database_source_configuration_cross_region_data_guard.dart';
import 'autonomous_database_source_configuration_cross_region_disaster_recovery.dart';
import 'autonomous_database_source_configuration_database_clone.dart';
import 'autonomous_database_source_configuration_point_in_time_restore.dart';
import 'autonomous_database_source_configuration_restore_from_backup.dart';

class const AutonomousDatabaseSourceConfiguration({
  final pulumi.Input<AutonomousDatabaseSourceConfigurationCloneToRefreshable?>?
  cloneToRefreshable,
  final pulumi.Input<
    AutonomousDatabaseSourceConfigurationCrossRegionDataGuard?
  >?
  crossRegionDataGuard,
  final pulumi.Input<
    AutonomousDatabaseSourceConfigurationCrossRegionDisasterRecovery?
  >?
  crossRegionDisasterRecovery,
  final pulumi.Input<AutonomousDatabaseSourceConfigurationDatabaseClone?>?
  databaseClone,
  final pulumi.Input<AutonomousDatabaseSourceConfigurationPointInTimeRestore?>?
  pointInTimeRestore,
  final pulumi.Input<AutonomousDatabaseSourceConfigurationRestoreFromBackup?>?
  restoreFromBackup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloneToRefreshable':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseSourceConfigurationCloneToRefreshable,
            Map<String, dynamic>
          >(cloneToRefreshable, (value) => value.toMap()),
      'crossRegionDataGuard':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseSourceConfigurationCrossRegionDataGuard,
            Map<String, dynamic>
          >(crossRegionDataGuard, (value) => value.toMap()),
      'crossRegionDisasterRecovery':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseSourceConfigurationCrossRegionDisasterRecovery,
            Map<String, dynamic>
          >(crossRegionDisasterRecovery, (value) => value.toMap()),
      'databaseClone':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseSourceConfigurationDatabaseClone,
            Map<String, dynamic>
          >(databaseClone, (value) => value.toMap()),
      'pointInTimeRestore':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseSourceConfigurationPointInTimeRestore,
            Map<String, dynamic>
          >(pointInTimeRestore, (value) => value.toMap()),
      'restoreFromBackup':
          ?pulumi.Input.mapOptionalInputValue<
            AutonomousDatabaseSourceConfigurationRestoreFromBackup,
            Map<String, dynamic>
          >(restoreFromBackup, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloneToRefreshable: pulumi.decodeOptionalObjectInput(
        map['cloneToRefreshable'],
        AutonomousDatabaseSourceConfigurationCloneToRefreshable.fromMap,
      ),
      crossRegionDataGuard: pulumi.decodeOptionalObjectInput(
        map['crossRegionDataGuard'],
        AutonomousDatabaseSourceConfigurationCrossRegionDataGuard.fromMap,
      ),
      crossRegionDisasterRecovery: pulumi.decodeOptionalObjectInput(
        map['crossRegionDisasterRecovery'],
        AutonomousDatabaseSourceConfigurationCrossRegionDisasterRecovery
            .fromMap,
      ),
      databaseClone: pulumi.decodeOptionalObjectInput(
        map['databaseClone'],
        AutonomousDatabaseSourceConfigurationDatabaseClone.fromMap,
      ),
      pointInTimeRestore: pulumi.decodeOptionalObjectInput(
        map['pointInTimeRestore'],
        AutonomousDatabaseSourceConfigurationPointInTimeRestore.fromMap,
      ),
      restoreFromBackup: pulumi.decodeOptionalObjectInput(
        map['restoreFromBackup'],
        AutonomousDatabaseSourceConfigurationRestoreFromBackup.fromMap,
      ),
    );
  }
}
