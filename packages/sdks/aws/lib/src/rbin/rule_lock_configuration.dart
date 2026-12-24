// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_lock_configuration_unlock_delay.dart';

class const RuleLockConfiguration({
  /// Information about the retention rule unlock delay. See `unlockDelay` below.
  required final pulumi.Input<RuleLockConfigurationUnlockDelay> unlockDelay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'unlockDelay':
          pulumi.Input.mapInputValue<
            RuleLockConfigurationUnlockDelay,
            Map<String, dynamic>
          >(unlockDelay, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      unlockDelay: pulumi.decodeObjectInput(
        map['unlockDelay'],
        RuleLockConfigurationUnlockDelay.fromMap,
      ),
    );
  }
}
