// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A2A Policy creation input.
class const A2APolicyCreationInput({
  /// The app consistent snapshot frequency (in minutes).
  final pulumi.Input<int?>? appConsistentFrequencyInMinutes,

  /// The crash consistent snapshot frequency (in minutes).
  final pulumi.Input<int?>? crashConsistentFrequencyInMinutes,

  /// The class type.
  /// Expected value is 'A2A'.
  required final pulumi.Input<String> instanceType,

  /// A value indicating whether multi-VM sync has to be enabled. Value should be 'Enabled' or 'Disabled'.
  required final pulumi.Input<dynamic> multiVmSyncStatus,

  /// The duration in minutes until which the recovery points need to be stored.
  final pulumi.Input<int?>? recoveryPointHistory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appConsistentFrequencyInMinutes': ?appConsistentFrequencyInMinutes,
      'crashConsistentFrequencyInMinutes': ?crashConsistentFrequencyInMinutes,
      'instanceType': instanceType,
      'multiVmSyncStatus': multiVmSyncStatus,
      'recoveryPointHistory': ?recoveryPointHistory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appConsistentFrequencyInMinutes: pulumi.decodeOptionalInput(
        map['appConsistentFrequencyInMinutes'],
        pulumi.decodeInt,
      ),
      crashConsistentFrequencyInMinutes: pulumi.decodeOptionalInput(
        map['crashConsistentFrequencyInMinutes'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      multiVmSyncStatus: pulumi.decodeInput(
        map['multiVmSyncStatus'],
        (value) => value,
      ),
      recoveryPointHistory: pulumi.decodeOptionalInput(
        map['recoveryPointHistory'],
        pulumi.decodeInt,
      ),
    );
  }
}
