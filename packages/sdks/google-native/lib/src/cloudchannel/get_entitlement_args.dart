// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudchannel_v1_get_entitlement_args_doc}
/// Arguments for getEntitlement.
/// {@endtemplate}
/// {@macro pulumi_cloudchannel_v1_get_entitlement_args_doc}
class const GetEntitlementArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> customerId,
  required final pulumi.Input<String> entitlementId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'customerId': customerId,
      'entitlementId': entitlementId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      customerId: pulumi.decodeInput(map['customerId'], pulumi.decodeString),
      entitlementId: pulumi.decodeInput(
        map['entitlementId'],
        pulumi.decodeString,
      ),
    );
  }
}
