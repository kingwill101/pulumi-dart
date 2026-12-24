// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_extended_s3_configuration_data_format_conversion_configuration_input_format_configuration.dart';
import 'firehose_delivery_stream_extended_s3_configuration_data_format_conversion_configuration_output_format_configuration.dart';
import 'firehose_delivery_stream_extended_s3_configuration_data_format_conversion_configuration_schema_configuration.dart';

class const FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfiguration({
  /// Defaults to `true`. Set it to `false` if you want to disable format conversion while preserving the configuration details.
  final pulumi.Input<bool?>? enabled,

  /// Deserializer that you want Kinesis Data Firehose to use to convert the format of your data from JSON. See `inputFormatConfiguration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfiguration
  >
  inputFormatConfiguration,

  /// Serializer that you want Kinesis Data Firehose to use to convert the format of your data to the Parquet or ORC format. See `outputFormatConfiguration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfiguration
  >
  outputFormatConfiguration,

  /// AWS Glue Data Catalog table that contains the column information. See `schemaConfiguration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationSchemaConfiguration
  >
  schemaConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'inputFormatConfiguration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfiguration,
            Map<String, dynamic>
          >(inputFormatConfiguration, (value) => value.toMap()),
      'outputFormatConfiguration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfiguration,
            Map<String, dynamic>
          >(outputFormatConfiguration, (value) => value.toMap()),
      'schemaConfiguration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationSchemaConfiguration,
            Map<String, dynamic>
          >(schemaConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      inputFormatConfiguration: pulumi.decodeObjectInput(
        map['inputFormatConfiguration'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfiguration
            .fromMap,
      ),
      outputFormatConfiguration: pulumi.decodeObjectInput(
        map['outputFormatConfiguration'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfiguration
            .fromMap,
      ),
      schemaConfiguration: pulumi.decodeObjectInput(
        map['schemaConfiguration'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationSchemaConfiguration
            .fromMap,
      ),
    );
  }
}
