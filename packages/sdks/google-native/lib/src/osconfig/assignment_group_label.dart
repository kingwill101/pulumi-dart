// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a group of VM intances that can be identified as having all these labels, for example "env=prod and app=web".
class const AssignmentGroupLabel({
  /// Google Compute Engine instance labels that must be present for an instance to be included in this assignment group.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': ?labels};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
