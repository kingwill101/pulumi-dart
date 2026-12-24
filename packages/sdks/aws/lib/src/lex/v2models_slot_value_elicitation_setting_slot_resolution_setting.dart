// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const V2modelsSlotValueElicitationSettingSlotResolutionSetting({
  /// Specifies whether assisted slot resolution is turned on for the slot or not.
  /// Valid values are `EnhancedFallback` or `Default`.
  /// If the value is `EnhancedFallback`, assisted slot resolution is activated when Amazon Lex defaults to the `AMAZON.FallbackIntent`.
  /// If the value is `Default`, assisted slot resolution is turned off.
  required final pulumi.Input<String> slotResolutionStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'slotResolutionStrategy': slotResolutionStrategy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      slotResolutionStrategy: pulumi.decodeInput(
        map['slotResolutionStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
