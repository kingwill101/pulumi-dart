// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleLockConfigurationUnlockDelay({
  /// Unit of time in which to measure the unlock delay. Currently, the unlock delay can be measure only in days.
  required final pulumi.Input<String> unlockDelayUnit,

  /// Unlock delay period, measured in the unit specified for UnlockDelayUnit.
  required final pulumi.Input<int> unlockDelayValue,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'unlockDelayUnit': unlockDelayUnit,
      'unlockDelayValue': unlockDelayValue,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unlockDelayUnit: pulumi.decodeInput(
        map['unlockDelayUnit'],
        pulumi.decodeString,
      ),
      unlockDelayValue: pulumi.decodeInput(
        map['unlockDelayValue'],
        pulumi.decodeInt,
      ),
    );
  }
}
