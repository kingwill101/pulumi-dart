// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_application_configuration_sql_application_configuration_reference_data_source_reference_schema_record_format_mapping_parameters.dart';

class const ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordFormat({
  /// Additional mapping information specific to the record format (such as JSON, CSV, or record fields delimited by some delimiter) on the streaming source. See `mappingParameters` Block below.
  required final pulumi.Input<
    ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordFormatMappingParameters
  >
  mappingParameters,

  /// Type of record format. Valid values: `CSV`, `JSON`.
  required final pulumi.Input<String> recordFormatType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mappingParameters':
          pulumi.Input.mapInputValue<
            ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordFormatMappingParameters,
            Map<String, dynamic>
          >(mappingParameters, (value) => value.toMap()),
      'recordFormatType': recordFormatType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mappingParameters: pulumi.decodeObjectInput(
        map['mappingParameters'],
        ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordFormatMappingParameters
            .fromMap,
      ),
      recordFormatType: pulumi.decodeInput(
        map['recordFormatType'],
        pulumi.decodeString,
      ),
    );
  }
}
