// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_inputs_schema_record_format_mapping_parameters_csv.dart';
import 'analytics_application_inputs_schema_record_format_mapping_parameters_json.dart';

class const AnalyticsApplicationInputsSchemaRecordFormatMappingParameters({
  final pulumi.Input<
    AnalyticsApplicationInputsSchemaRecordFormatMappingParametersCsv?
  >?
  csv,
  final pulumi.Input<
    AnalyticsApplicationInputsSchemaRecordFormatMappingParametersJson?
  >?
  json,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csv':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationInputsSchemaRecordFormatMappingParametersCsv,
            Map<String, dynamic>
          >(csv, (value) => value.toMap()),
      'json':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationInputsSchemaRecordFormatMappingParametersJson,
            Map<String, dynamic>
          >(json, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csv: pulumi.decodeOptionalObjectInput(
        map['csv'],
        AnalyticsApplicationInputsSchemaRecordFormatMappingParametersCsv
            .fromMap,
      ),
      json: pulumi.decodeOptionalObjectInput(
        map['json'],
        AnalyticsApplicationInputsSchemaRecordFormatMappingParametersJson
            .fromMap,
      ),
    );
  }
}
