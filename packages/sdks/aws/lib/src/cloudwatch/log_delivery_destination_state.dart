// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_delivery_destination_delivery_destination_configuration.dart';

/// Input properties used for looking up and filtering LogDeliveryDestination resources.
class const LogDeliveryDestinationState({
  /// ARN of the delivery destination.
  final pulumi.Input<String?>? arn,

  /// The AWS resource that will receive the logs. Required for CloudWatch Logs, Amazon S3, and Firehose destinations. Not required for X-Ray trace delivery destinations.
  final pulumi.Input<LogDeliveryDestinationDeliveryDestinationConfiguration?>?
  deliveryDestinationConfiguration,

  /// The type of delivery destination. Valid values: `S3`, `CWL`, `FH`, `XRAY`. Required for X-Ray trace delivery destinations. For other destination types, this is computed from the `destinationResourceArn`.
  final pulumi.Input<String?>? deliveryDestinationType,

  /// The name for this delivery destination.
  final pulumi.Input<String?>? name,

  /// The format of the logs that are sent to this delivery destination. Valid values: `json`, `plain`, `w3c`, `raw`, `parquet`.
  final pulumi.Input<String?>? outputFormat,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deliveryDestinationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            LogDeliveryDestinationDeliveryDestinationConfiguration,
            Map<String, dynamic>
          >(deliveryDestinationConfiguration, (value) => value.toMap()),
      'deliveryDestinationType': ?deliveryDestinationType,
      'name': ?name,
      'outputFormat': ?outputFormat,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deliveryDestinationConfiguration: pulumi.decodeOptionalObjectInput(
        map['deliveryDestinationConfiguration'],
        LogDeliveryDestinationDeliveryDestinationConfiguration.fromMap,
      ),
      deliveryDestinationType: pulumi.decodeOptionalInput(
        map['deliveryDestinationType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputFormat: pulumi.decodeOptionalInput(
        map['outputFormat'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
