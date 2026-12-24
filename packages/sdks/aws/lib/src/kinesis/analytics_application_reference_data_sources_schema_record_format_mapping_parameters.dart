// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_reference_data_sources_schema_record_format_mapping_parameters_csv.dart';
import 'analytics_application_reference_data_sources_schema_record_format_mapping_parameters_json.dart';

class const AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParameters({
  final pulumi.Input<
    AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParametersCsv?
  >?
  csv,
  final pulumi.Input<
    AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParametersJson?
  >?
  json,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csv':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParametersCsv,
            Map<String, dynamic>
          >(csv, (value) => value.toMap()),
      'json':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParametersJson,
            Map<String, dynamic>
          >(json, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csv: pulumi.decodeOptionalObjectInput(
        map['csv'],
        AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParametersCsv
            .fromMap,
      ),
      json: pulumi.decodeOptionalObjectInput(
        map['json'],
        AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParametersJson
            .fromMap,
      ),
    );
  }
}
