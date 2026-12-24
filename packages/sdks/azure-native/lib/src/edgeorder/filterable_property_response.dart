// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Different types of filters supported and its values.
class const FilterablePropertyResponse({
  /// Values to be filtered.
  required final pulumi.Input<List<String>> supportedValues,

  /// Type of product filter.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'supportedValues': supportedValues, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      supportedValues: pulumi.decodeInput(
        map['supportedValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
