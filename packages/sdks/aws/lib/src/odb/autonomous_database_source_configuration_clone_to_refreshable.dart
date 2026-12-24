// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseSourceConfigurationCloneToRefreshable({
  /// Automatic refresh frequency in seconds.
  final pulumi.Input<int?>? autoRefreshFrequencyInSeconds,

  /// Refresh lag in seconds.
  final pulumi.Input<int?>? autoRefreshPointLagInSeconds,

  /// Clone type.
  final pulumi.Input<String?>? cloneType,

  /// Clone open mode.
  final pulumi.Input<String?>? openMode,

  /// Refresh mode.
  final pulumi.Input<String?>? refreshableMode,

  /// ID of the source Autonomous Database.
  required final pulumi.Input<String> sourceAutonomousDatabaseId,

  /// RFC3339 automatic refresh start timestamp.
  final pulumi.Input<String?>? timeOfAutoRefreshStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRefreshFrequencyInSeconds': ?autoRefreshFrequencyInSeconds,
      'autoRefreshPointLagInSeconds': ?autoRefreshPointLagInSeconds,
      'cloneType': ?cloneType,
      'openMode': ?openMode,
      'refreshableMode': ?refreshableMode,
      'sourceAutonomousDatabaseId': sourceAutonomousDatabaseId,
      'timeOfAutoRefreshStart': ?timeOfAutoRefreshStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRefreshFrequencyInSeconds: pulumi.decodeOptionalInput(
        map['autoRefreshFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
      autoRefreshPointLagInSeconds: pulumi.decodeOptionalInput(
        map['autoRefreshPointLagInSeconds'],
        pulumi.decodeInt,
      ),
      cloneType: pulumi.decodeOptionalInput(
        map['cloneType'],
        pulumi.decodeString,
      ),
      openMode: pulumi.decodeOptionalInput(
        map['openMode'],
        pulumi.decodeString,
      ),
      refreshableMode: pulumi.decodeOptionalInput(
        map['refreshableMode'],
        pulumi.decodeString,
      ),
      sourceAutonomousDatabaseId: pulumi.decodeInput(
        map['sourceAutonomousDatabaseId'],
        pulumi.decodeString,
      ),
      timeOfAutoRefreshStart: pulumi.decodeOptionalInput(
        map['timeOfAutoRefreshStart'],
        pulumi.decodeString,
      ),
    );
  }
}
