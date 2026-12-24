// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerDefaultActionForwardTargetGroup({
  /// ID or ARN of the target group.
  required final pulumi.Input<String> targetGroupIdentifier,

  /// Weight assigned to the target group that determines the proportion of traffic it receives.
  required final pulumi.Input<int> weight,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetGroupIdentifier': targetGroupIdentifier,
      'weight': weight,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetGroupIdentifier: pulumi.decodeInput(
        map['targetGroupIdentifier'],
        pulumi.decodeString,
      ),
      weight: pulumi.decodeInput(map['weight'], pulumi.decodeInt),
    );
  }
}
