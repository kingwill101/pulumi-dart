// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A fatal problem encountered during the execution of the build.
class const FailureInfoResponse({
  /// Explains the failure issue in more detail using hard-coded text.
  required final pulumi.Input<String> detail,

  /// The name of the failure.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'detail': detail, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detail: pulumi.decodeInput(map['detail'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
