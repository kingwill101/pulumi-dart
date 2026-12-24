// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolManagement({
  /// Whether the nodes will be automatically repaired. Enabled by default.
  required final pulumi.Input<bool> autoRepair,

  /// Whether the nodes will be automatically upgraded. Enabled by default.
  required final pulumi.Input<bool> autoUpgrade,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRepair': autoRepair,
      'autoUpgrade': autoUpgrade,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRepair: pulumi.decodeInput(map['autoRepair'], pulumi.decodeBool),
      autoUpgrade: pulumi.decodeInput(map['autoUpgrade'], pulumi.decodeBool),
    );
  }
}
