// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the spatial aggregation model.
class const SpatialAggregation({
  /// Dimensions considered for spatial aggregation.
  required final pulumi.Input<List<String>> dimensions,

  /// Type of spatial aggregation.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dimensions': dimensions, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
