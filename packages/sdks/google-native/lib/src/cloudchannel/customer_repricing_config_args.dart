// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_channel_v1_repricing_config.dart';

/// {@template pulumi_cloudchannel_v1_customer_repricing_config_args_doc}
/// The set of arguments for CustomerRepricingConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudchannel_v1_customer_repricing_config_args_doc}
class const CustomerRepricingConfigArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> customerId,

  /// The configuration for bill modifications made by a reseller before sending it to customers.
  required final pulumi.Input<GoogleCloudChannelV1RepricingConfig>
  repricingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'customerId': customerId,
      'repricingConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudChannelV1RepricingConfig,
            Map<String, dynamic>
          >(repricingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      repricingConfig: pulumi.decodeObjectInput(
        map['repricingConfig'],
        GoogleCloudChannelV1RepricingConfig.fromMap,
      ),
    );
  }
}
