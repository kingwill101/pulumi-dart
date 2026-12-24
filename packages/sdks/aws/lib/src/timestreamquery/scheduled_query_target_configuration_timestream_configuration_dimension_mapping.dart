// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryTargetConfigurationTimestreamConfigurationDimensionMapping({
  /// Type for the dimension. Valid value: `VARCHAR`.
  required final pulumi.Input<String> dimensionValueType,

  /// Column name from query result.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensionValueType': dimensionValueType,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensionValueType: pulumi.decodeInput(
        map['dimensionValueType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
