// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VMware Cbt specific policy details.
class const VmwareCbtPolicyDetailsResponse({
  /// The app consistent snapshot frequency in minutes.
  final pulumi.Input<int?>? appConsistentFrequencyInMinutes,

  /// The crash consistent snapshot frequency in minutes.
  final pulumi.Input<int?>? crashConsistentFrequencyInMinutes,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'VMwareCbt'.
  required final pulumi.Input<String> instanceType,

  /// The duration in minutes until which the recovery points need to be stored.
  final pulumi.Input<int?>? recoveryPointHistoryInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appConsistentFrequencyInMinutes': ?appConsistentFrequencyInMinutes,
      'crashConsistentFrequencyInMinutes': ?crashConsistentFrequencyInMinutes,
      'instanceType': instanceType,
      'recoveryPointHistoryInMinutes': ?recoveryPointHistoryInMinutes,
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
      recoveryPointHistoryInMinutes: pulumi.decodeOptionalInput(
        map['recoveryPointHistoryInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
