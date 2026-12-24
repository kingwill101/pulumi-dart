// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_configuration_set_delivery_option.dart';
import 'get_configuration_set_reputation_option.dart';
import 'get_configuration_set_sending_option.dart';
import 'get_configuration_set_suppression_option.dart';
import 'get_configuration_set_tracking_option.dart';
import 'get_configuration_set_vdm_option.dart';

/// Result data returned by getConfigurationSet.
class const GetConfigurationSetResult({
  /// ARN of the configuration set.
  final String? arn,
  final String? configurationSetName,

  /// Object that defines the dedicated IP pool used to send emails with the configuration set.
  final List<GetConfigurationSetDeliveryOption>? deliveryOptions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Object that defines whether Amazon SES collects reputation metrics for emails sent with the configuration set.
  final List<GetConfigurationSetReputationOption>? reputationOptions,

  /// Object that defines whether Amazon SES can send email sent with the configuration set.
  final List<GetConfigurationSetSendingOption>? sendingOptions,

  /// Object that contains information about the suppression list preferences for your account.
  final List<GetConfigurationSetSuppressionOption>? suppressionOptions,

  /// Key-value map of resource tags.
  final Map<String, String>? tags,

  /// Object that defines the open and click tracking options for emails sent with the configuration set.
  final List<GetConfigurationSetTrackingOption>? trackingOptions,

  /// Object that contains information about the VDM preferences for your configuration set.
  final List<GetConfigurationSetVdmOption>? vdmOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configurationSetName': ?configurationSetName,
      'deliveryOptions': ?switch (deliveryOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationSetDeliveryOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'region': ?region,
      'reputationOptions': ?switch (reputationOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationSetReputationOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sendingOptions': ?switch (sendingOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationSetSendingOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'suppressionOptions': ?switch (suppressionOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationSetSuppressionOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'trackingOptions': ?switch (trackingOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationSetTrackingOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'vdmOptions': ?switch (vdmOptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetConfigurationSetVdmOption,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      configurationSetName: pulumi.decodeOptional(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      deliveryOptions: pulumi.decodeOptional(
        map['deliveryOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationSetDeliveryOption.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      reputationOptions: pulumi.decodeOptional(
        map['reputationOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationSetReputationOption.fromMap,
        ),
      ),
      sendingOptions: pulumi.decodeOptional(
        map['sendingOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationSetSendingOption.fromMap,
        ),
      ),
      suppressionOptions: pulumi.decodeOptional(
        map['suppressionOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationSetSuppressionOption.fromMap,
        ),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trackingOptions: pulumi.decodeOptional(
        map['trackingOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationSetTrackingOption.fromMap,
        ),
      ),
      vdmOptions: pulumi.decodeOptional(
        map['vdmOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetConfigurationSetVdmOption.fromMap,
        ),
      ),
    );
  }
}
