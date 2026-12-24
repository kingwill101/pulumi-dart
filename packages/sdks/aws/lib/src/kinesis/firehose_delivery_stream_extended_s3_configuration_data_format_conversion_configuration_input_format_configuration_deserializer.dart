// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_extended_s3_configuration_data_format_conversion_configuration_input_format_configuration_deserializer_hive_json_ser_de.dart';
import 'firehose_delivery_stream_extended_s3_configuration_data_format_conversion_configuration_input_format_configuration_deserializer_open_xjson_ser_de.dart';

class const FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfigurationDeserializer({
  /// Native Hive / HCatalog JsonSerDe. See `hiveJsonSerDe` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfigurationDeserializerHiveJsonSerDe?
  >?
  hiveJsonSerDe,

  /// OpenX SerDe. See `openXJsonSerDe` block below for details.
  final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfigurationDeserializerOpenXJsonSerDe?
  >?
  openXJsonSerDe,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hiveJsonSerDe':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfigurationDeserializerHiveJsonSerDe,
            Map<String, dynamic>
          >(hiveJsonSerDe, (value) => value.toMap()),
      'openXJsonSerDe':
          ?pulumi.Input.mapOptionalInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfigurationDeserializerOpenXJsonSerDe,
            Map<String, dynamic>
          >(openXJsonSerDe, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hiveJsonSerDe: pulumi.decodeOptionalObjectInput(
        map['hiveJsonSerDe'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfigurationDeserializerHiveJsonSerDe
            .fromMap,
      ),
      openXJsonSerDe: pulumi.decodeOptionalObjectInput(
        map['openXJsonSerDe'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationInputFormatConfigurationDeserializerOpenXJsonSerDe
            .fromMap,
      ),
    );
  }
}
