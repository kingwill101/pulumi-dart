// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_registered_features_response.dart';

/// Subscription details for the Edge Profile
class const EdgeProfileSubscriptionResponse({
  /// ARM ID of the subscription
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? locationPlacementId,
  final pulumi.Input<String?>? quotaId,
  final pulumi.Input<List<SubscriptionRegisteredFeaturesResponse>?>?
  registeredFeatures,
  final pulumi.Input<String?>? registrationDate,

  /// Edge Subscription Registration ID
  final pulumi.Input<String?>? registrationId,
  final pulumi.Input<String?>? serializedDetails,
  final pulumi.Input<String?>? state,
  final pulumi.Input<String?>? subscriptionId,
  final pulumi.Input<String?>? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'locationPlacementId': ?locationPlacementId,
      'quotaId': ?quotaId,
      'registeredFeatures':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionRegisteredFeaturesResponse>,
            List<Map<String, dynamic>>
          >(
            registeredFeatures,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionRegisteredFeaturesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'registrationDate': ?registrationDate,
      'registrationId': ?registrationId,
      'serializedDetails': ?serializedDetails,
      'state': ?state,
      'subscriptionId': ?subscriptionId,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      locationPlacementId: pulumi.decodeOptionalInput(
        map['locationPlacementId'],
        pulumi.decodeString,
      ),
      quotaId: pulumi.decodeOptionalInput(map['quotaId'], pulumi.decodeString),
      registeredFeatures: pulumi.decodeOptionalInput(
        map['registeredFeatures'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionRegisteredFeaturesResponse.fromMap,
        ),
      ),
      registrationDate: pulumi.decodeOptionalInput(
        map['registrationDate'],
        pulumi.decodeString,
      ),
      registrationId: pulumi.decodeOptionalInput(
        map['registrationId'],
        pulumi.decodeString,
      ),
      serializedDetails: pulumi.decodeOptionalInput(
        map['serializedDetails'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tenantId: pulumi.decodeOptionalInput(
        map['tenantId'],
        pulumi.decodeString,
      ),
    );
  }
}
