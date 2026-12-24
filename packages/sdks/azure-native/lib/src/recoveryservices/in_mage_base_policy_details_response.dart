// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Base class for the policies of providers using InMage replication.
class const InMageBasePolicyDetailsResponse({
  /// The app consistent snapshot frequency in minutes.
  final pulumi.Input<int?>? appConsistentFrequencyInMinutes,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'InMageBasePolicyDetails'.
  required final pulumi.Input<String> instanceType,

  /// A value indicating whether multi-VM sync has to be enabled.
  final pulumi.Input<String?>? multiVmSyncStatus,

  /// The duration in minutes until which the recovery points need to be stored.
  final pulumi.Input<int?>? recoveryPointHistory,

  /// The recovery point threshold in minutes.
  final pulumi.Input<int?>? recoveryPointThresholdInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appConsistentFrequencyInMinutes': ?appConsistentFrequencyInMinutes,
      'instanceType': instanceType,
      'multiVmSyncStatus': ?multiVmSyncStatus,
      'recoveryPointHistory': ?recoveryPointHistory,
      'recoveryPointThresholdInMinutes': ?recoveryPointThresholdInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appConsistentFrequencyInMinutes: pulumi.decodeOptionalInput(
        map['appConsistentFrequencyInMinutes'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      multiVmSyncStatus: pulumi.decodeOptionalInput(
        map['multiVmSyncStatus'],
        pulumi.decodeString,
      ),
      recoveryPointHistory: pulumi.decodeOptionalInput(
        map['recoveryPointHistory'],
        pulumi.decodeInt,
      ),
      recoveryPointThresholdInMinutes: pulumi.decodeOptionalInput(
        map['recoveryPointThresholdInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
