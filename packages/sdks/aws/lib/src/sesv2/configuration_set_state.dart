// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'configuration_set_delivery_options.dart';
import 'configuration_set_reputation_options.dart';
import 'configuration_set_sending_options.dart';
import 'configuration_set_suppression_options.dart';
import 'configuration_set_tracking_options.dart';
import 'configuration_set_vdm_options.dart';

/// Input properties used for looking up and filtering ConfigurationSet resources.
class const ConfigurationSetState({
  /// ARN of the Configuration Set.
  final pulumi.Input<String?>? arn,

  /// Name of the configuration set.
  final pulumi.Input<String?>? configurationSetName,

  /// Object that defines the dedicated IP pool that is used to send emails that you send using the configuration set. See `deliveryOptions` Block for details.
  final pulumi.Input<ConfigurationSetDeliveryOptions?>? deliveryOptions,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Object that defines whether or not Amazon SES collects reputation metrics for the emails that you send that use the configuration set. See `reputationOptions` Block for details.
  final pulumi.Input<ConfigurationSetReputationOptions?>? reputationOptions,

  /// Object that defines whether or not Amazon SES can send email that you send using the configuration set. See `sendingOptions` Block for details.
  final pulumi.Input<ConfigurationSetSendingOptions?>? sendingOptions,

  /// Object that contains information about the suppression list preferences for your account. See `suppressionOptions` Block for details.
  final pulumi.Input<ConfigurationSetSuppressionOptions?>? suppressionOptions,

  /// Map of tags to assign to the service. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Object that defines the open and click tracking options for emails that you send using the configuration set. See `trackingOptions` Block for details.
  final pulumi.Input<ConfigurationSetTrackingOptions?>? trackingOptions,

  /// Object that defines the VDM settings that apply to emails that you send using the configuration set. See `vdmOptions` Block for details.
  final pulumi.Input<ConfigurationSetVdmOptions?>? vdmOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'configurationSetName': ?configurationSetName,
      'deliveryOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetDeliveryOptions,
            Map<String, dynamic>
          >(deliveryOptions, (value) => value.toMap()),
      'region': ?region,
      'reputationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetReputationOptions,
            Map<String, dynamic>
          >(reputationOptions, (value) => value.toMap()),
      'sendingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetSendingOptions,
            Map<String, dynamic>
          >(sendingOptions, (value) => value.toMap()),
      'suppressionOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetSuppressionOptions,
            Map<String, dynamic>
          >(suppressionOptions, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'trackingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetTrackingOptions,
            Map<String, dynamic>
          >(trackingOptions, (value) => value.toMap()),
      'vdmOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigurationSetVdmOptions,
            Map<String, dynamic>
          >(vdmOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      configurationSetName: pulumi.decodeOptionalInput(
        map['configurationSetName'],
        pulumi.decodeString,
      ),
      deliveryOptions: pulumi.decodeOptionalObjectInput(
        map['deliveryOptions'],
        ConfigurationSetDeliveryOptions.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      reputationOptions: pulumi.decodeOptionalObjectInput(
        map['reputationOptions'],
        ConfigurationSetReputationOptions.fromMap,
      ),
      sendingOptions: pulumi.decodeOptionalObjectInput(
        map['sendingOptions'],
        ConfigurationSetSendingOptions.fromMap,
      ),
      suppressionOptions: pulumi.decodeOptionalObjectInput(
        map['suppressionOptions'],
        ConfigurationSetSuppressionOptions.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trackingOptions: pulumi.decodeOptionalObjectInput(
        map['trackingOptions'],
        ConfigurationSetTrackingOptions.fromMap,
      ),
      vdmOptions: pulumi.decodeOptionalObjectInput(
        map['vdmOptions'],
        ConfigurationSetVdmOptions.fromMap,
      ),
    );
  }
}
