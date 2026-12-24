// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodeManagement defines the set of node management services turned on for the node pool.
class const NodeManagementContainerV1beta1({
  /// Whether the nodes will be automatically repaired.
  final pulumi.Input<bool?>? autoRepair,

  /// Whether the nodes will be automatically upgraded.
  final pulumi.Input<bool?>? autoUpgrade,

  /// Specifies the Auto Upgrade knobs for the node pool.
  final pulumi.Input<Map<String, dynamic>?>? upgradeOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRepair': ?autoRepair,
      'autoUpgrade': ?autoUpgrade,
      'upgradeOptions': ?upgradeOptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRepair: pulumi.decodeOptionalInput(
        map['autoRepair'],
        pulumi.decodeBool,
      ),
      autoUpgrade: pulumi.decodeOptionalInput(
        map['autoUpgrade'],
        pulumi.decodeBool,
      ),
      upgradeOptions: pulumi.decodeOptionalInput(
        map['upgradeOptions'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
