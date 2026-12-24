// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the change that you want to make to the instance properties.
class const InstancePropertiesPatchResponseComputeBeta({
  /// The label key-value pairs that you want to patch onto the instance.
  required final pulumi.Input<Map<String, String>> labels,

  /// The metadata key-value pairs that you want to patch onto the instance. For more information, see Project and instance metadata.
  required final pulumi.Input<Map<String, String>> metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'labels': labels, 'metadata': metadata};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
