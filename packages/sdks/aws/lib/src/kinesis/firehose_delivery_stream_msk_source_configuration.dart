// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firehose_delivery_stream_msk_source_configuration_authentication_configuration.dart';

class const FirehoseDeliveryStreamMskSourceConfiguration({
  /// Authentication configuration of the Amazon MSK cluster. See `authenticationConfiguration` block below for details.
  required final pulumi.Input<
    FirehoseDeliveryStreamMskSourceConfigurationAuthenticationConfiguration
  >
  authenticationConfiguration,

  /// ARN of the Amazon MSK cluster.
  required final pulumi.Input<String> mskClusterArn,

  /// Start date and time in UTC for the offset position within your MSK topic from where Firehose begins to read. By default, this is set to timestamp when Firehose becomes Active. If you want to create a Firehose stream with Earliest start position set the `readFromTimestamp` parameter to Epoch (1970-01-01T00:00:00Z).
  final pulumi.Input<String?>? readFromTimestamp,

  /// Topic name within the Amazon MSK cluster.
  required final pulumi.Input<String> topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationConfiguration':
          pulumi.Input.mapInputValue<
            FirehoseDeliveryStreamMskSourceConfigurationAuthenticationConfiguration,
            Map<String, dynamic>
          >(authenticationConfiguration, (value) => value.toMap()),
      'mskClusterArn': mskClusterArn,
      'readFromTimestamp': ?readFromTimestamp,
      'topicName': topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationConfiguration: pulumi.decodeObjectInput(
        map['authenticationConfiguration'],
        FirehoseDeliveryStreamMskSourceConfigurationAuthenticationConfiguration
            .fromMap,
      ),
      mskClusterArn: pulumi.decodeInput(
        map['mskClusterArn'],
        pulumi.decodeString,
      ),
      readFromTimestamp: pulumi.decodeOptionalInput(
        map['readFromTimestamp'],
        pulumi.decodeString,
      ),
      topicName: pulumi.decodeInput(map['topicName'], pulumi.decodeString),
    );
  }
}
