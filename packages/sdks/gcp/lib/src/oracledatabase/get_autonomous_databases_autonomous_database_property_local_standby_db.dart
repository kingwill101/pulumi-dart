// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAutonomousDatabasesAutonomousDatabasePropertyLocalStandbyDb({
  /// The date and time the Autonomous Data Guard role was switched for the
  /// standby Autonomous Database.
  required final pulumi.Input<String> dataGuardRoleChangedTime,

  /// The date and time the Disaster Recovery role was switched for the standby
  /// Autonomous Database.
  required final pulumi.Input<String> disasterRecoveryRoleChangedTime,

  /// The amount of time, in seconds, that the data of the standby database lags
  /// in comparison to the data of the primary database.
  required final pulumi.Input<String> lagTimeDuration,

  /// The additional details about the current lifecycle state of the
  /// Autonomous Database.
  required final pulumi.Input<String> lifecycleDetails,

  /// Possible values:
  /// STATE_UNSPECIFIED
  /// PROVISIONING
  /// AVAILABLE
  /// STOPPING
  /// STOPPED
  /// STARTING
  /// TERMINATING
  /// TERMINATED
  /// UNAVAILABLE
  /// RESTORE_IN_PROGRESS
  /// RESTORE_FAILED
  /// BACKUP_IN_PROGRESS
  /// SCALE_IN_PROGRESS
  /// AVAILABLE_NEEDS_ATTENTION
  /// UPDATING
  /// MAINTENANCE_IN_PROGRESS
  /// RESTARTING
  /// RECREATING
  /// ROLE_CHANGE_IN_PROGRESS
  /// UPGRADING
  /// INACCESSIBLE
  /// STANDBY
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataGuardRoleChangedTime': dataGuardRoleChangedTime,
      'disasterRecoveryRoleChangedTime': disasterRecoveryRoleChangedTime,
      'lagTimeDuration': lagTimeDuration,
      'lifecycleDetails': lifecycleDetails,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataGuardRoleChangedTime: pulumi.decodeInput(
        map['dataGuardRoleChangedTime'],
        pulumi.decodeString,
      ),
      disasterRecoveryRoleChangedTime: pulumi.decodeInput(
        map['disasterRecoveryRoleChangedTime'],
        pulumi.decodeString,
      ),
      lagTimeDuration: pulumi.decodeInput(
        map['lagTimeDuration'],
        pulumi.decodeString,
      ),
      lifecycleDetails: pulumi.decodeInput(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
