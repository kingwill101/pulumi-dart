// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppHostingTrafficRolloutPolicyRequiredPath({
  /// The pattern to match against.
  required final pulumi.Input<String> pattern,

  /// The type of pattern to match against.
  /// Possible values are: `RE2`, `GLOB`, `PREFIX`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pattern': pattern, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pattern: pulumi.decodeInput(map['pattern'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
