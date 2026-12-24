// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Allows filtering to one or more specific event types. If event types are present, those and only those event types will be transmitted to the cluster. Other types will be skipped. If no filter is specified, or no event types are present, all event types will be sent
class const FilterResponseContainerV1beta1({
  /// Event types to allowlist.
  required final pulumi.Input<List<String>> eventType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'eventType': eventType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventType: pulumi.decodeInput(
        map['eventType'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
