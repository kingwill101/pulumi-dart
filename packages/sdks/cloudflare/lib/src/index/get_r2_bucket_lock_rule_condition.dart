// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetR2BucketLockRuleCondition({
  required final pulumi.Input<String> date,
  required final pulumi.Input<int> maxAgeSeconds,

  /// Available values: "Age", "Date", "Indefinite".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'date': date,
      'maxAgeSeconds': maxAgeSeconds,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      date: pulumi.decodeInput(map['date'], pulumi.decodeString),
      maxAgeSeconds: pulumi.decodeInput(map['maxAgeSeconds'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
