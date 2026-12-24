// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'customer_subscription_registered_features.dart';

/// Holds Customer subscription details. Clients can display available products to unregistered customers by explicitly passing subscription details.
class const CustomerSubscriptionDetails({
  /// Location placement Id of a subscription.
  final pulumi.Input<String?>? locationPlacementId,

  /// Quota ID of a subscription.
  required final pulumi.Input<String> quotaId,

  /// List of registered feature flags for subscription.
  final pulumi.Input<List<CustomerSubscriptionRegisteredFeatures>?>?
  registeredFeatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationPlacementId': ?locationPlacementId,
      'quotaId': quotaId,
      'registeredFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomerSubscriptionRegisteredFeatures>,
            List<Map<String, dynamic>>
          >(
            registeredFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  CustomerSubscriptionRegisteredFeatures,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationPlacementId: pulumi.decodeOptionalInput(
        map['locationPlacementId'],
        pulumi.decodeString,
      ),
      quotaId: pulumi.decodeInput(map['quotaId'], pulumi.decodeString),
      registeredFeatures: pulumi.decodeOptionalInput(
        map['registeredFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomerSubscriptionRegisteredFeatures.fromMap,
        ),
      ),
    );
  }
}
