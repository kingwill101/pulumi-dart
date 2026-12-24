// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Standard options for isolating this app profile's traffic from other use cases.
class const StandardIsolationResponse({
  /// The priority of requests sent using this app profile.
  required final pulumi.Input<String> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'priority': priority};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeString),
    );
  }
}
