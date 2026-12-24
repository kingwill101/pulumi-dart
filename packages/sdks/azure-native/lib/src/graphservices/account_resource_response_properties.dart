// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Property bag from billing account
class const AccountResourceResponseProperties({
  /// Customer owned application ID
  required final pulumi.Input<String> appId,

  /// Billing Plan Id
  required final pulumi.Input<String> billingPlanId,

  /// Provisioning state.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': appId,
      'billingPlanId': billingPlanId,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeInput(map['appId'], pulumi.decodeString),
      billingPlanId: pulumi.decodeInput(
        map['billingPlanId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
