// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_upgrade_options_response_container_v1beta1.dart';

/// NodeManagement defines the set of node management services turned on for the node pool.
class const NodeManagementResponseContainerV1beta1({
  /// Whether the nodes will be automatically repaired.
  required final pulumi.Input<bool> autoRepair,

  /// Whether the nodes will be automatically upgraded.
  required final pulumi.Input<bool> autoUpgrade,

  /// Specifies the Auto Upgrade knobs for the node pool.
  required final pulumi.Input<AutoUpgradeOptionsResponseContainerV1beta1>
  upgradeOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRepair': autoRepair,
      'autoUpgrade': autoUpgrade,
      'upgradeOptions':
          pulumi.Input.mapInputValue<
            AutoUpgradeOptionsResponseContainerV1beta1,
            Map<String, dynamic>
          >(upgradeOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRepair: pulumi.decodeInput(map['autoRepair'], pulumi.decodeBool),
      autoUpgrade: pulumi.decodeInput(map['autoUpgrade'], pulumi.decodeBool),
      upgradeOptions: pulumi.decodeObjectInput(
        map['upgradeOptions'],
        AutoUpgradeOptionsResponseContainerV1beta1.fromMap,
      ),
    );
  }
}
