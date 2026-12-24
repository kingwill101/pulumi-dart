// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_target_configuration_timestream_configuration_dimension_mapping.dart';
import 'scheduled_query_target_configuration_timestream_configuration_mixed_measure_mapping.dart';
import 'scheduled_query_target_configuration_timestream_configuration_multi_measure_mappings.dart';

class const ScheduledQueryTargetConfigurationTimestreamConfiguration({
  /// Name of Timestream database to which the query result will be written.
  required final pulumi.Input<String> databaseName,

  /// Configuration block for mapping of column(s) from the query result to the dimension in the destination table. See below.
  required final pulumi.Input<
    List<
      ScheduledQueryTargetConfigurationTimestreamConfigurationDimensionMapping
    >
  >
  dimensionMappings,

  /// Name of the measure column.
  final pulumi.Input<String?>? measureNameColumn,

  /// Configuration block for how to map measures to multi-measure records. See below.
  final pulumi.Input<
    List<
      ScheduledQueryTargetConfigurationTimestreamConfigurationMixedMeasureMapping
    >?
  >?
  mixedMeasureMappings,

  /// Configuration block for multi-measure mappings. Only one of `mixedMeasureMappings` or `multiMeasureMappings` can be provided. `multiMeasureMappings` can be used to ingest data as multi measures in the derived table. See below.
  final pulumi.Input<
    ScheduledQueryTargetConfigurationTimestreamConfigurationMultiMeasureMappings?
  >?
  multiMeasureMappings,

  /// Name of Timestream table that the query result will be written to. The table should be within the same database that is provided in Timestream configuration.
  required final pulumi.Input<String> tableName,

  /// Column from query result that should be used as the time column in destination table. Column type for this should be TIMESTAMP.
  required final pulumi.Input<String> timeColumn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'dimensionMappings':
          pulumi.Input.mapInputValue<
            List<
              ScheduledQueryTargetConfigurationTimestreamConfigurationDimensionMapping
            >,
            List<Map<String, dynamic>>
          >(
            dimensionMappings,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryTargetConfigurationTimestreamConfigurationDimensionMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'measureNameColumn': ?measureNameColumn,
      'mixedMeasureMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ScheduledQueryTargetConfigurationTimestreamConfigurationMixedMeasureMapping
            >,
            List<Map<String, dynamic>>
          >(
            mixedMeasureMappings,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryTargetConfigurationTimestreamConfigurationMixedMeasureMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'multiMeasureMappings':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduledQueryTargetConfigurationTimestreamConfigurationMultiMeasureMappings,
            Map<String, dynamic>
          >(multiMeasureMappings, (value) => value.toMap()),
      'tableName': tableName,
      'timeColumn': timeColumn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      dimensionMappings: pulumi.decodeInput(
        map['dimensionMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryTargetConfigurationTimestreamConfigurationDimensionMapping
              .fromMap,
        ),
      ),
      measureNameColumn: pulumi.decodeOptionalInput(
        map['measureNameColumn'],
        pulumi.decodeString,
      ),
      mixedMeasureMappings: pulumi.decodeOptionalInput(
        map['mixedMeasureMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryTargetConfigurationTimestreamConfigurationMixedMeasureMapping
              .fromMap,
        ),
      ),
      multiMeasureMappings: pulumi.decodeOptionalObjectInput(
        map['multiMeasureMappings'],
        ScheduledQueryTargetConfigurationTimestreamConfigurationMultiMeasureMappings
            .fromMap,
      ),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      timeColumn: pulumi.decodeInput(map['timeColumn'], pulumi.decodeString),
    );
  }
}
