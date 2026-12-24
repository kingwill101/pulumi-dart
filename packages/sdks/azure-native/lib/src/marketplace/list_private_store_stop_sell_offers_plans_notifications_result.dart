// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stop_sell_offers_plans_notifications_list_properties_response.dart';

/// Result data returned by listPrivateStoreStopSellOffersPlansNotifications.
class const ListPrivateStoreStopSellOffersPlansNotificationsResult({
  final List<StopSellOffersPlansNotificationsListPropertiesResponse>?
  stopSellNotifications,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stopSellNotifications': ?switch (stopSellNotifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            StopSellOffersPlansNotificationsListPropertiesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stopSellNotifications: pulumi.decodeOptional(
        map['stopSellNotifications'],
        (value) => pulumi.decodeObjectList(
          value,
          StopSellOffersPlansNotificationsListPropertiesResponse.fromMap,
        ),
      ),
    );
  }
}
