// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_extended_s3_configuration_data_format_conversion_configuration_output_format_configuration_serializer_orc_ser_de.dart';
import 'firehose_delivery_stream_extended_s3_configuration_data_format_conversion_configuration_output_format_configuration_serializer_parquet_ser_de.dart';

class const FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializer({
  /// Converts data to the ORC format before storing it in Amazon S3. For more information, see [Apache ORC](https://orc.apache.org/docs/). See `orcSerDe` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializerOrcSerDe?
  >?
  orcSerDe,

  /// Converts data to the Parquet format before storing it in Amazon S3. For more information, see [Apache Parquet](https://parquet.apache.org/docs/). See `parquetSerDe` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializerParquetSerDe?
  >?
  parquetSerDe,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'orcSerDe':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializerOrcSerDe,
            Map<String, dynamic>
          >(orcSerDe, (value) => value.toMap()),
      'parquetSerDe':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializerParquetSerDe,
            Map<String, dynamic>
          >(parquetSerDe, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      orcSerDe: pulumi.decodeOptionalObjectInput(
        map['orcSerDe'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializerOrcSerDe
            .fromMap,
      ),
      parquetSerDe: pulumi.decodeOptionalObjectInput(
        map['parquetSerDe'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializerParquetSerDe
            .fromMap,
      ),
    );
  }
}
