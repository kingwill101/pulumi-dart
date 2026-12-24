// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_notification_details_response.dart';

/// New plans notification details
class const NewNotificationsResponse({
  /// Gets offer display name
  final pulumi.Input<String?>? displayName,

  /// Gets or sets the icon url
  final pulumi.Input<String?>? icon,

  /// Gets a value indicating whether future plans is enabled.
  final pulumi.Input<bool?>? isFuturePlansEnabled,

  /// Gets or sets the notification message id
  final pulumi.Input<double?>? messageCode,

  /// Gets offer id
  final pulumi.Input<String?>? offerId,

  /// Gets or sets removed plans notifications
  final pulumi.Input<List<PlanNotificationDetailsResponse>?>? plans,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'icon': ?icon,
      'isFuturePlansEnabled': ?isFuturePlansEnabled,
      'messageCode': ?messageCode,
      'offerId': ?offerId,
      'plans':
          ?pulumi.Input.mapOptionalInputValue<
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      icon: pulumi.decodeOptionalInput(map['icon'], pulumi.decodeString),
      isFuturePlansEnabled: pulumi.decodeOptionalInput(
        map['isFuturePlansEnabled'],
        pulumi.decodeBool,
      ),
      messageCode: pulumi.decodeOptionalInput(
        map['messageCode'],
        pulumi.decodeNumber,
      ),
      offerId: pulumi.decodeOptionalInput(map['offerId'], pulumi.decodeString),
      plans: pulumi.decodeOptionalInput(
        map['plans'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanNotificationDetailsResponse.fromMap,
        ),
      ),
    );
  }
}
