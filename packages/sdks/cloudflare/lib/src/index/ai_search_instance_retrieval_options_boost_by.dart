// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiSearchInstanceRetrievalOptionsBoostBy({
  /// Boost direction. 'desc' = higher values rank higher (e.g. newer timestamps). 'asc' = lower values rank higher. 'exists' = boost chunks that have the field. 'not*exists' = boost chunks that lack the field. Optional — defaults to 'asc' for numeric/datetime fields, 'exists' for text/boolean fields.
  /// Available values: "asc", "desc", "exists", "not*exists".
  final pulumi.Input<String?>? direction,

  /// Metadata field name to boost by. Use 'timestamp' for document freshness, or any custom*metadata field. Numeric and datetime fields support all four directions (asc, desc, exists, not*exists); text/boolean fields only support exists/not_exists.
  required final pulumi.Input<String> field,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'direction': ?direction, 'field': field};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      field: pulumi.decodeInput(map['field'], pulumi.decodeString),
    );
  }
}
