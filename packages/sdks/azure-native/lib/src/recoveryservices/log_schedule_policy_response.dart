// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Log policy schedule.
class const LogSchedulePolicyResponse({
  /// Frequency of the log schedule operation of this policy in minutes.
  final pulumi.Input<int?>? scheduleFrequencyInMins,

  /// This property will be used as the discriminator for deciding the specific types in the polymorphic chain of types.
  /// Expected value is 'LogSchedulePolicy'.
  required final pulumi.Input<String> schedulePolicyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'scheduleFrequencyInMins': ?scheduleFrequencyInMins,
      'schedulePolicyType': schedulePolicyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      scheduleFrequencyInMins: pulumi.decodeOptionalInput(
        map['scheduleFrequencyInMins'],
        pulumi.decodeInt,
      ),
      schedulePolicyType: pulumi.decodeInput(
        map['schedulePolicyType'],
        pulumi.decodeString,
      ),
    );
  }
}
