// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Applies the repricing configuration at the entitlement level.
class const GoogleCloudChannelV1RepricingConfigEntitlementGranularity({
  /// Resource name of the entitlement. Format: accounts/{account_id}/customers/{customer_id}/entitlements/{entitlement_id}
  final pulumi.Input<String?>? entitlement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'entitlement': ?entitlement};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entitlement: pulumi.decodeOptionalInput(
        map['entitlement'],
        pulumi.decodeString,
      ),
    );
  }
}
