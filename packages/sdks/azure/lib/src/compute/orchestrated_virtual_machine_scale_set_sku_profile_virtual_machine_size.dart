// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OrchestratedVirtualMachineScaleSetSkuProfileVirtualMachineSize({
  /// The name of the VM SKU which should be used for this Virtual Machine Scale Set, such as `Standard_B1ls` or `Standard_B2s`.
  ///
  /// &gt; **Note:** `skuProfile` currently supports `Standard_` VM size names from the general-purpose `A`, `B`, `D`, `E`, and `F` families. Specialized families such as `L`, `DC`, and `EC` are not supported. Additional Azure service compatibility limitations may still apply to valid-looking VM size combinations.
  required final pulumi.Input<String> name,

  /// Specifies the priority rank of the VM size. Possible values are integers between `1` and `3`, inclusive. Lower values represent higher priority.
  ///
  /// &gt; **Note:** `rank` can only be set when the parent `skuProfile` block sets `allocationStrategy` to `Prioritized`.
  final pulumi.Input<int?>? rank,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'rank': ?rank};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rank: pulumi.decodeOptionalInput(map['rank'], pulumi.decodeInt),
    );
  }
}
