// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryTargetConfigurationTimestreamConfigurationMultiMeasureMappingsMultiMeasureAttributeMapping({
  /// Type of the attribute to be read from the source column. Valid values are `BIGINT`, `BOOLEAN`, `DOUBLE`, `VARCHAR`, `TIMESTAMP`.
  required final pulumi.Input<String> measureValueType,

  /// Source column from where the attribute value is to be read.
  required final pulumi.Input<String> sourceColumn,

  /// Custom name to be used for attribute name in derived table. If not provided, `sourceColumn` is used.
  final pulumi.Input<String?>? targetMultiMeasureAttributeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'measureValueType': measureValueType,
      'sourceColumn': sourceColumn,
      'targetMultiMeasureAttributeName': ?targetMultiMeasureAttributeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      measureValueType: pulumi.decodeInput(
        map['measureValueType'],
        pulumi.decodeString,
      ),
      sourceColumn: pulumi.decodeInput(
        map['sourceColumn'],
        pulumi.decodeString,
      ),
      targetMultiMeasureAttributeName: pulumi.decodeOptionalInput(
        map['targetMultiMeasureAttributeName'],
        pulumi.decodeString,
      ),
    );
  }
}
