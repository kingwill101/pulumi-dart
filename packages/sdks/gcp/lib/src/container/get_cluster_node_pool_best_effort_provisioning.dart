// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterNodePoolBestEffortProvisioning({
  /// Whether node pool creation ignores non-fatal errors like stockout to provision as many nodes as possible, eventually bringing up the target number of nodes.
  required final pulumi.Input<bool> enabled,

  /// Minimum number of nodes that must be provisioned for the creation to be considered successful. Can only be set when enabled is true.
  required final pulumi.Input<int> minProvisionNodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'minProvisionNodes': minProvisionNodes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      minProvisionNodes: pulumi.decodeInput(
        map['minProvisionNodes'],
        pulumi.decodeInt,
      ),
    );
  }
}
