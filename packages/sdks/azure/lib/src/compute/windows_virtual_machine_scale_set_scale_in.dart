// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsVirtualMachineScaleSetScaleIn({
  /// Should the virtual machines chosen for removal be force deleted when the virtual machine scale set is being scaled-in? Possible values are `true` or `false`. Defaults to `false`.
  final pulumi.Input<bool?>? forceDeletionEnabled,

  /// The scale-in policy rule that decides which virtual machines are chosen for removal when a Virtual Machine Scale Set is scaled in. Possible values for the scale-in policy rules are `Default`, `NewestVM` and `OldestVM`, defaults to `Default`. For more information about scale in policy, please [refer to this doc](https://docs.microsoft.com/azure/virtual-machine-scale-sets/virtual-machine-scale-sets-scale-in-policy).
  final pulumi.Input<String?>? rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'forceDeletionEnabled': ?forceDeletionEnabled,
      'rule': ?rule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      forceDeletionEnabled: pulumi.decodeOptionalInput(
        map['forceDeletionEnabled'],
        pulumi.decodeBool,
      ),
      rule: pulumi.decodeOptionalInput(map['rule'], pulumi.decodeString),
    );
  }
}
