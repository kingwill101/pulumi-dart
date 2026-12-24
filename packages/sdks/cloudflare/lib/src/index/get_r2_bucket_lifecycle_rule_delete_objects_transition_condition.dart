// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetR2BucketLifecycleRuleDeleteObjectsTransitionCondition({
  required final pulumi.Input<String> date,
  required final pulumi.Input<int> maxAge,

  /// Available values: "Age", "Date".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'date': date, 'maxAge': maxAge, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      date: pulumi.decodeInput(map['date'], pulumi.decodeString),
      maxAge: pulumi.decodeInput(map['maxAge'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
