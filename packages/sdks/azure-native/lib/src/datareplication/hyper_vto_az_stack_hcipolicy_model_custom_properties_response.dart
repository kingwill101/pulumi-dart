// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// HyperV To AzStackHCI Policy model custom properties.
class const HyperVToAzStackHCIPolicyModelCustomPropertiesResponse({
  /// Gets or sets the app consistent snapshot frequency (in minutes).
  required final pulumi.Input<int> appConsistentFrequencyInMinutes,

  /// Gets or sets the crash consistent snapshot frequency (in minutes).
  required final pulumi.Input<int> crashConsistentFrequencyInMinutes,

  /// Gets or sets the instance type.
  /// Expected value is 'HyperVToAzStackHCI'.
  required final pulumi.Input<String> instanceType,

  /// Gets or sets the duration in minutes until which the recovery points need to be
  /// stored.
  required final pulumi.Input<int> recoveryPointHistoryInMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appConsistentFrequencyInMinutes': appConsistentFrequencyInMinutes,
      'crashConsistentFrequencyInMinutes': crashConsistentFrequencyInMinutes,
      'instanceType': instanceType,
      'recoveryPointHistoryInMinutes': recoveryPointHistoryInMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appConsistentFrequencyInMinutes: pulumi.decodeInput(
        map['appConsistentFrequencyInMinutes'],
        pulumi.decodeInt,
      ),
      crashConsistentFrequencyInMinutes: pulumi.decodeInput(
        map['crashConsistentFrequencyInMinutes'],
        pulumi.decodeInt,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      recoveryPointHistoryInMinutes: pulumi.decodeInput(
        map['recoveryPointHistoryInMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
