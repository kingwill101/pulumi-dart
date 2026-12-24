// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupInstanceMaintenancePolicy({
  /// Specifies the upper limit on the number of instances that are in the InService or Pending state with a healthy status during an instance replacement activity.
  required final pulumi.Input<int> maxHealthyPercentage,

  /// Specifies the lower limit on the number of instances that must be in the InService state with a healthy status during an instance replacement activity.
  required final pulumi.Input<int> minHealthyPercentage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxHealthyPercentage': maxHealthyPercentage,
      'minHealthyPercentage': minHealthyPercentage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxHealthyPercentage: pulumi.decodeInput(
        map['maxHealthyPercentage'],
        pulumi.decodeInt,
      ),
      minHealthyPercentage: pulumi.decodeInput(
        map['minHealthyPercentage'],
        pulumi.decodeInt,
      ),
    );
  }
}
