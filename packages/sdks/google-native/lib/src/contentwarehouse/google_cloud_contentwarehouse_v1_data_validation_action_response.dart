// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the action responsible for data validation operations.
class const GoogleCloudContentwarehouseV1DataValidationActionResponse({
  /// Map of (K, V) -&gt; (field, string condition to be evaluated on the field) E.g., ("age", "age &gt; 18 && age &lt; 60") entry triggers validation of field age with the given condition. Map entries will be ANDed during validation.
  required final pulumi.Input<Map<String, String>> conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'conditions': conditions};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
