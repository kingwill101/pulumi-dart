// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudchannel_v1_get_customer_repricing_config_args_doc}
/// Arguments for getCustomerRepricingConfig.
/// {@endtemplate}
/// {@macro pulumi_cloudchannel_v1_get_customer_repricing_config_args_doc}
class const GetCustomerRepricingConfigArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> customerId,
  required final pulumi.Input<String> customerRepricingConfigId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'customerId': customerId,
      'customerRepricingConfigId': customerRepricingConfigId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      customerRepricingConfigId: pulumi.decodeInput(
        map['customerRepricingConfigId'],
        pulumi.decodeString,
      ),
    );
  }
}
