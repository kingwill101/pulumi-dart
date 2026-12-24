// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appservice_web_app_active_slot_web_app_active_slot_args_doc}
/// The set of arguments for WebAppActiveSlot.
/// {@endtemplate}
/// {@macro pulumi_appservice_web_app_active_slot_web_app_active_slot_args_doc}
class const WebAppActiveSlotArgs({
  /// The swap action should overwrite the Production slot's network configuration with the configuration from this slot. Defaults to `true`. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? overwriteNetworkConfig,

  /// The ID of the Slot to swap with `Production`.
  required final pulumi.Input<String> slotId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'overwriteNetworkConfig': ?overwriteNetworkConfig,
      'slotId': slotId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      overwriteNetworkConfig: pulumi.decodeOptionalInput(
        map['overwriteNetworkConfig'],
        pulumi.decodeBool,
      ),
      slotId: pulumi.decodeInput(map['slotId'], pulumi.decodeString),
    );
  }
}
