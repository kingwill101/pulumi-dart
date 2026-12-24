// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_extended_s3_configuration_data_format_conversion_configuration_output_format_configuration_serializer.dart';

class const FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfiguration({
  /// Which serializer to use. You can choose either the ORC SerDe or the Parquet SerDe. See `serializer` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializer
  >
  serializer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'serializer':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializer,
            Map<String, dynamic>
          >(serializer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serializer: pulumi.decodeObjectInput(
        map['serializer'],
        FirehoseDeliveryStreamExtendedS3ConfigurationDataFormatConversionConfigurationOutputFormatConfigurationSerializer
            .fromMap,
      ),
    );
  }
}
