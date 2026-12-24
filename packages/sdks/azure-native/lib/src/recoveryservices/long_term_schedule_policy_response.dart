// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Long term policy schedule.
class const LongTermSchedulePolicyResponse({
  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'LongTermSchedulePolicy'.
  required final pulumi.Input<String> schedulePolicyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'schedulePolicyType': schedulePolicyType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      schedulePolicyType: pulumi.decodeInput(
        map['schedulePolicyType'],
        pulumi.decodeString,
      ),
    );
  }
}
