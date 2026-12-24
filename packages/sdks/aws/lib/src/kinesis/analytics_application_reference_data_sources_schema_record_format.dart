// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analytics_application_reference_data_sources_schema_record_format_mapping_parameters.dart';

class const AnalyticsApplicationReferenceDataSourcesSchemaRecordFormat({
  final pulumi.Input<
    AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParameters?
  >?
  mappingParameters,

  /// Type of Record Format of the reference data source.
  final pulumi.Input<String?>? recordFormatType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mappingParameters':
          ?pulumi.Input.mapOptionalInputValue<
            AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParameters,
            Map<String, dynamic>
          >(mappingParameters, (value) => value.toMap()),
      'recordFormatType': ?recordFormatType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mappingParameters: pulumi.decodeOptionalObjectInput(
        map['mappingParameters'],
        AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParameters
            .fromMap,
      ),
      recordFormatType: pulumi.decodeOptionalInput(
        map['recordFormatType'],
        pulumi.decodeString,
      ),
    );
  }
}
