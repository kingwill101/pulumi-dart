// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsVirtualMachineScaleSetAutomaticOsUpgradePolicy({
  /// Should automatic rollbacks be disabled?
  required final pulumi.Input<bool> disableAutomaticRollback,

  /// Should OS Upgrades automatically be applied to Scale Set instances in a rolling fashion when a newer version of the OS Image becomes available?
  required final pulumi.Input<bool> enableAutomaticOsUpgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableAutomaticRollback': disableAutomaticRollback,
      'enableAutomaticOsUpgrade': enableAutomaticOsUpgrade,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableAutomaticRollback: pulumi.decodeInput(
        map['disableAutomaticRollback'],
        pulumi.decodeBool,
      ),
      enableAutomaticOsUpgrade: pulumi.decodeInput(
        map['enableAutomaticOsUpgrade'],
        pulumi.decodeBool,
      ),
    );
  }
}
