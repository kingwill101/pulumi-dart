// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetOrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize({
  /// The name of this Orchestrated Virtual Machine Scale Set.
  required final pulumi.Input<String> name,

  /// The rank of the VM size when `allocationStrategy` is set to `Prioritized`.
  required final pulumi.Input<int> rank,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'rank': rank};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeInput(map['rank'], pulumi.decodeInt),
    );
  }
}
