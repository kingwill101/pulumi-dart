// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_sql_application_configuration_input_input_schema_record_column.dart';
import 'application_application_configuration_sql_application_configuration_input_input_schema_record_format.dart';

class const ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchema({
  /// Mapping of each data element in the streaming source to the corresponding column in the in-application stream. See `recordColumn` Block below.
  required final pulumi.Input<
    List<
      ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchemaRecordColumn
    >
  >
  recordColumns,

  /// Encoding of the records in the streaming source. For example, `UTF-8`.
  final pulumi.Input<String?>? recordEncoding,

  /// Format of the records on the streaming source. See `recordFormat` Block below.
  required final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchemaRecordFormat
  >
  recordFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordColumns':
          pulumi.Input.mapInputValue<
            List<
              ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchemaRecordColumn
            >,
            List<Map<String, dynamic>>
          >(
            recordColumns,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchemaRecordColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'recordEncoding': ?recordEncoding,
      'recordFormat':
          pulumi.Input.mapInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchemaRecordFormat,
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
          ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchemaRecordColumn
              .fromMap,
        ),
      ),
      recordEncoding: pulumi.decodeOptionalInput(
        map['recordEncoding'],
        pulumi.decodeString,
      ),
      recordFormat: pulumi.decodeObjectInput(
        map['recordFormat'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationInputInputSchemaRecordFormat
            .fromMap,
      ),
    );
  }
}
