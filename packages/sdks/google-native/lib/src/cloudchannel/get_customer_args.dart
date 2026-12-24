// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudchannel_v1_get_customer_args_doc}
/// Arguments for getCustomer.
/// {@endtemplate}
/// {@macro pulumi_cloudchannel_v1_get_customer_args_doc}
class const GetCustomerArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> channelPartnerLinkId,
  required final pulumi.Input<String> customerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'channelPartnerLinkId': channelPartnerLinkId,
      'customerId': customerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      channelPartnerLinkId: pulumi.decodeInput(
        map['channelPartnerLinkId'],
        pulumi.decodeString,
      ),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
    );
  }
}
