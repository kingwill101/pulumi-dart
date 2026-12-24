// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_notification_details_response.dart';

/// List of stop sell offers and plans notifications.
class const StopSellOffersPlansNotificationsListPropertiesResponse({
  /// The offer display name
  required final pulumi.Input<String> displayName,

  /// The icon url
  required final pulumi.Input<String> icon,

  /// A value indicating whether entire offer is in stop sell or only few of its plans
  required final pulumi.Input<bool> isEntire,

  /// The notification message code
  required final pulumi.Input<double> messageCode,

  /// The offer id
  required final pulumi.Input<String> offerId,

  /// The list of removed plans notifications
  required final pulumi.Input<List<PlanNotificationDetailsResponse>> plans,

  /// True if the offer has public plans
  required final pulumi.Input<bool> publicContext,

  /// The subscriptions related to private plans
  required final pulumi.Input<List<String>> subscriptionsIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'icon': icon,
      'isEntire': isEntire,
      'messageCode': messageCode,
      'offerId': offerId,
      'plans':
          pulumi.Input.mapInputValue<
            List<PlanNotificationDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            plans,
            (value) =>
                pulumi.Input.encodeList<
                  PlanNotificationDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'publicContext': publicContext,
      'subscriptionsIds': subscriptionsIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      icon: pulumi.decodeInput(map['icon'], pulumi.decodeString),
      isEntire: pulumi.decodeInput(map['isEntire'], pulumi.decodeBool),
      messageCode: pulumi.decodeInput(map['messageCode'], pulumi.decodeNumber),
      offerId: pulumi.decodeInput(map['offerId'], pulumi.decodeString),
      plans: pulumi.decodeInput(
        map['plans'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanNotificationDetailsResponse.fromMap,
        ),
      ),
      publicContext: pulumi.decodeInput(
        map['publicContext'],
        pulumi.decodeBool,
      ),
      subscriptionsIds: pulumi.decodeInput(
        map['subscriptionsIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
