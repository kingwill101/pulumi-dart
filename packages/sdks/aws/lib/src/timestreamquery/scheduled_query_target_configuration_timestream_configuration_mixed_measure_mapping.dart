// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_target_configuration_timestream_configuration_mixed_measure_mapping_multi_measure_attribute_mapping.dart';

class const ScheduledQueryTargetConfigurationTimestreamConfigurationMixedMeasureMapping({
  /// Refers to the value of measureName in a result row. This field is required if `measureNameColumn` is provided.
  final pulumi.Input<String?>? measureName,

  /// Type of the value that is to be read from `sourceColumn`. Valid values are `BIGINT`, `BOOLEAN`, `DOUBLE`, `VARCHAR`, `MULTI`.
  required final pulumi.Input<String> measureValueType,

  /// Configuration block for attribute mappings for `MULTI` value measures. Required when `measureValueType` is `MULTI`. See below.
  final pulumi.Input<
    List<
      ScheduledQueryTargetConfigurationTimestreamConfigurationMixedMeasureMappingMultiMeasureAttributeMapping
    >?
  >?
  multiMeasureAttributeMappings,

  /// Source column from which measure-value is to be read for result materialization.
  final pulumi.Input<String?>? sourceColumn,

  /// Target measure name to be used. If not provided, the target measure name by default is `measureName`, if provided, or `sourceColumn` otherwise.
  final pulumi.Input<String?>? targetMeasureName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'measureName': ?measureName,
      'measureValueType': measureValueType,
      'multiMeasureAttributeMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ScheduledQueryTargetConfigurationTimestreamConfigurationMixedMeasureMappingMultiMeasureAttributeMapping
            >,
            List<Map<String, dynamic>>
          >(
            multiMeasureAttributeMappings,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryTargetConfigurationTimestreamConfigurationMixedMeasureMappingMultiMeasureAttributeMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceColumn': ?sourceColumn,
      'targetMeasureName': ?targetMeasureName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      measureName: pulumi.decodeOptionalInput(
        map['measureName'],
        pulumi.decodeString,
      ),
      measureValueType: pulumi.decodeInput(
        map['measureValueType'],
        pulumi.decodeString,
      ),
      multiMeasureAttributeMappings: pulumi.decodeOptionalInput(
        map['multiMeasureAttributeMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryTargetConfigurationTimestreamConfigurationMixedMeasureMappingMultiMeasureAttributeMapping
              .fromMap,
        ),
      ),
      sourceColumn: pulumi.decodeOptionalInput(
        map['sourceColumn'],
        pulumi.decodeString,
      ),
      targetMeasureName: pulumi.decodeOptionalInput(
        map['targetMeasureName'],
        pulumi.decodeString,
      ),
    );
  }
}
