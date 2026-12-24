// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The aggregation expression to be used in the report.
class const ReportConfigAggregationResponse({
  /// The name of the aggregation function to use.
  required final pulumi.Input<String> function,

  /// The name of the column to aggregate.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'function': function, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      function: pulumi.decodeInput(map['function'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
