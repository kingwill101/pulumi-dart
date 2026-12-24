// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains criteria for selecting Targets. Attributes provided must match the target resource in order for policy restrictions to apply. E.g. if id "prod" and labels "foo: bar" are given the target resource must match both that id and have that label in order to be selected.
class const TargetAttributeResponse({
  /// Target labels.
  required final pulumi.Input<Map<String, String>> labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': labels};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
