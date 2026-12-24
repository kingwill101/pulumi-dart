// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FunctionAppActiveSlot resources.
class const FunctionAppActiveSlotState({
  /// The timestamp of the last successful swap with `Production`
  final pulumi.Input<String?>? lastSuccessfulSwap,

  /// The swap action should overwrite the Production slot's network configuration with the configuration from this slot. Defaults to `true`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? overwriteNetworkConfig,

  /// The ID of the Slot to swap with `Production`.
  final pulumi.Input<String?>? slotId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastSuccessfulSwap': ?lastSuccessfulSwap,
      'overwriteNetworkConfig': ?overwriteNetworkConfig,
      'slotId': ?slotId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastSuccessfulSwap: pulumi.decodeOptionalInput(
        map['lastSuccessfulSwap'],
        pulumi.decodeString,
      ),
      overwriteNetworkConfig: pulumi.decodeOptionalInput(
        map['overwriteNetworkConfig'],
        pulumi.decodeBool,
      ),
      slotId: pulumi.decodeOptionalInput(map['slotId'], pulumi.decodeString),
    );
  }
}
