// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_reference_data_sources_schema_record_column.dart';
import 'analytics_application_reference_data_sources_schema_record_format.dart';

class const AnalyticsApplicationReferenceDataSourcesSchema({
  required final pulumi.Input<
    List<AnalyticsApplicationReferenceDataSourcesSchemaRecordColumn>
  >
  recordColumns,
  final pulumi.Input<String?>? recordEncoding,
  required final pulumi.Input<
    AnalyticsApplicationReferenceDataSourcesSchemaRecordFormat
  >
  recordFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordColumns':
          pulumi.Input.mapInputValue<
            List<AnalyticsApplicationReferenceDataSourcesSchemaRecordColumn>,
            List<Map<String, dynamic>>
          >(
            recordColumns,
            (value) =>
                pulumi.Input.encodeList<
                  AnalyticsApplicationReferenceDataSourcesSchemaRecordColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recordEncoding': ?recordEncoding,
      'recordFormat':
          pulumi.Input.mapInputValue<
            AnalyticsApplicationReferenceDataSourcesSchemaRecordFormat,
            Map<String, dynamic>
          >(recordFormat, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordColumns: pulumi.decodeInput(
        map['recordColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          AnalyticsApplicationReferenceDataSourcesSchemaRecordColumn.fromMap,
        ),
      ),
      recordEncoding: pulumi.decodeOptionalInput(
        map['recordEncoding'],
        pulumi.decodeString,
      ),
      recordFormat: pulumi.decodeObjectInput(
        map['recordFormat'],
        AnalyticsApplicationReferenceDataSourcesSchemaRecordFormat.fromMap,
      ),
    );
  }
}
