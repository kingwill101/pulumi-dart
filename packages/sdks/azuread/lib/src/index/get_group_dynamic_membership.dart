// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGroupDynamicMembership({
  /// Whether rule processing is "On" (true) or "Paused" (false).
  required final pulumi.Input<bool> enabled,

  /// The rule that determines membership of this group.
  required final pulumi.Input<String> rule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'enabled': enabled, 'rule': rule};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      rule: pulumi.decodeInput(map['rule'], pulumi.decodeString),
    );
  }
}
