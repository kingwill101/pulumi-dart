// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetR2BucketLifecycleRuleAbortMultipartUploadsTransitionCondition({
  required final pulumi.Input<int> maxAge,

  /// Available values: "Age".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxAge': maxAge, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxAge: pulumi.decodeInput(map['maxAge'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
