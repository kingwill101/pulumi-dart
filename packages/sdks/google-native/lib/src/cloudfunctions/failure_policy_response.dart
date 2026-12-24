// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the policy in case of function's execution failure. If empty, then defaults to ignoring failures (i.e. not retrying them).
class const FailurePolicyResponse({
  /// If specified, then the function will be retried in case of a failure.
  required final pulumi.Input<Map<String, dynamic>> retry,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'retry': retry};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retry: pulumi.decodeInput(
        map['retry'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
