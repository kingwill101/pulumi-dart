// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_http_endpoint_configuration_request_configuration_common_attribute.dart';

class const FirehoseDeliveryStreamHttpEndpointConfigurationRequestConfiguration({
  /// Metadata sent to the HTTP endpoint destination. See `commonAttributes` block below for details.
  final pulumi.Input<
    List<
      FirehoseDeliveryStreamHttpEndpointConfigurationRequestConfigurationCommonAttribute
    >?
  >?
  commonAttributes,

  /// Kinesis Data Firehose uses the content encoding to compress the body of a request before sending the request to the destination. Valid values are `NONE` and `GZIP`.  Default value is `NONE`.
  final pulumi.Input<String?>? contentEncoding,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FirehoseDeliveryStreamHttpEndpointConfigurationRequestConfigurationCommonAttribute
            >,
            List<Map<String, dynamic>>
          >(
            commonAttributes,
            (value) =>
                pulumi.Input.encodeList<
                  FirehoseDeliveryStreamHttpEndpointConfigurationRequestConfigurationCommonAttribute,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'contentEncoding': ?contentEncoding,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonAttributes: pulumi.decodeOptionalInput(
        map['commonAttributes'],
        (value) => pulumi.decodeObjectList(
          value,
          FirehoseDeliveryStreamHttpEndpointConfigurationRequestConfigurationCommonAttribute
              .fromMap,
        ),
      ),
      contentEncoding: pulumi.decodeOptionalInput(
        map['contentEncoding'],
        pulumi.decodeString,
      ),
    );
  }
}
