// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionEventTriggerFailurePolicy({
  /// Whether the function should be retried on failure.
  required final pulumi.Input<bool> retry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'retry': retry};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(retry: pulumi.decodeInput(map['retry'], pulumi.decodeBool));
  }
}
