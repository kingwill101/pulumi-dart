// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_sql_application_configuration_reference_data_source_reference_schema_record_column.dart';
import 'application_application_configuration_sql_application_configuration_reference_data_source_reference_schema_record_format.dart';

class const ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchema({
  /// Mapping of each data element in the streaming source to the corresponding column in the in-application stream. See `recordColumn` Block above.
  required final pulumi.Input<
    List<
      ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordColumn
    >
  >
  recordColumns,

  /// Encoding of the records in the streaming source. For example, `UTF-8`.
  final pulumi.Input<String?>? recordEncoding,

  /// Format of the records on the streaming source. See `recordFormat` Block above.
  required final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordFormat
  >
  recordFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordColumns':
          pulumi.Input.mapInputValue<
            List<
              ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordColumn
            >,
            List<Map<String, dynamic>>
          >(
            recordColumns,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recordEncoding': ?recordEncoding,
      'recordFormat':
          pulumi.Input.mapInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordFormat,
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
          ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordColumn
              .fromMap,
        ),
      ),
      recordEncoding: pulumi.decodeOptionalInput(
        map['recordEncoding'],
        pulumi.decodeString,
      ),
      recordFormat: pulumi.decodeObjectInput(
        map['recordFormat'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordFormat
            .fromMap,
      ),
    );
  }
}
