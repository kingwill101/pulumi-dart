// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GuestPoliciesAssignmentGroupLabel({
  /// Google Compute Engine instance labels that must be present for an instance to be included in this assignment group.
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
