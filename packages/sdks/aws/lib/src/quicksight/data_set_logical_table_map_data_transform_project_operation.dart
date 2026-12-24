// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataSetLogicalTableMapDataTransformProjectOperation({
  /// Projected columns.
  required final pulumi.Input<List<String>> projectedColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'projectedColumns': projectedColumns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectedColumns: pulumi.decodeInput(
        map['projectedColumns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
