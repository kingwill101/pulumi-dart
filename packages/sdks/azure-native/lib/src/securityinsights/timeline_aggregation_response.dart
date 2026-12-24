// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// timeline aggregation information per kind
class const TimelineAggregationResponse({
  /// the total items found for a kind
  required final pulumi.Input<int> count,

  /// the query kind
  required final pulumi.Input<String> kind,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'kind': kind};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
    );
  }
}
