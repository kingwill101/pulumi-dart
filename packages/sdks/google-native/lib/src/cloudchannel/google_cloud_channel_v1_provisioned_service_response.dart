// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Service provisioned for an entitlement.
class const GoogleCloudChannelV1ProvisionedServiceResponse({
  /// The product pertaining to the provisioning resource as specified in the Offer.
  required final pulumi.Input<String> productId,

  /// Provisioning ID of the entitlement. For Google Workspace, this is the underlying Subscription ID. For Google Cloud, this is the Billing Account ID of the billing subaccount.
  required final pulumi.Input<String> provisioningId,

  /// The SKU pertaining to the provisioning resource as specified in the Offer.
  required final pulumi.Input<String> skuId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'productId': productId,
      'provisioningId': provisioningId,
      'skuId': skuId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      provisioningId: pulumi.decodeInput(
        map['provisioningId'],
        pulumi.decodeString,
      ),
      skuId: pulumi.decodeInput(map['skuId'], pulumi.decodeString),
    );
  }
}
