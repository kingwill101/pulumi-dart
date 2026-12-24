// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_delivery_s3_delivery_configuration.dart';

/// {@template pulumi_cloudwatch_log_delivery_log_delivery_args_doc}
/// The set of arguments for LogDelivery.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_log_delivery_log_delivery_args_doc}
class const LogDeliveryArgs({
  /// The ARN of the delivery destination to use for this delivery.
  required final pulumi.Input<String> deliveryDestinationArn,

  /// The name of the delivery source to use for this delivery.
  required final pulumi.Input<String> deliverySourceName,

  /// The field delimiter to use between record fields when the final output format of a delivery is in `plain`, `w3c`, or `raw` format.
  final pulumi.Input<String?>? fieldDelimiter,

  /// The list of record fields to be delivered to the destination, in order. The valid field names vary by the `logType` of the delivery source. For a CloudFront `ACCESS_LOGS` source, see [Configure standard logging (v2)](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/standard-logging.html#standard-logging-real-time-log-selection) for the supported values.
  final pulumi.Input<List<String>?>? recordFields,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Parameters that are valid only when the delivery's delivery destination is an S3 bucket.
  final pulumi.Input<List<LogDeliveryS3DeliveryConfiguration>?>?
  s3DeliveryConfigurations,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliveryDestinationArn': deliveryDestinationArn,
      'deliverySourceName': deliverySourceName,
      'fieldDelimiter': ?fieldDelimiter,
      'recordFields': ?recordFields,
      'region': ?region,
      's3DeliveryConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogDeliveryS3DeliveryConfiguration>,
            List<Map<String, dynamic>>
          >(
            s3DeliveryConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  LogDeliveryS3DeliveryConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliveryDestinationArn: pulumi.decodeInput(
        map['deliveryDestinationArn'],
        pulumi.decodeString,
      ),
      deliverySourceName: pulumi.decodeInput(
        map['deliverySourceName'],
        pulumi.decodeString,
      ),
      fieldDelimiter: pulumi.decodeOptionalInput(
        map['fieldDelimiter'],
        pulumi.decodeString,
      ),
      recordFields: pulumi.decodeOptionalInput(
        map['recordFields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3DeliveryConfigurations: pulumi.decodeOptionalInput(
        map['s3DeliveryConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          LogDeliveryS3DeliveryConfiguration.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
