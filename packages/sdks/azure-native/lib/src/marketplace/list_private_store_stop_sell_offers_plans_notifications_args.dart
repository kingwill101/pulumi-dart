// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_marketplace_list_private_store_stop_sell_offers_plans_notifications_args_doc}
/// Arguments for listPrivateStoreStopSellOffersPlansNotifications.
/// {@endtemplate}
/// {@macro pulumi_marketplace_list_private_store_stop_sell_offers_plans_notifications_args_doc}
class const ListPrivateStoreStopSellOffersPlansNotificationsArgs({
  /// The store ID - must use the tenant ID
  required final pulumi.Input<String> privateStoreId,
  final pulumi.Input<List<String>?>? subscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateStoreId': privateStoreId,
      'subscriptions': ?subscriptions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateStoreId: pulumi.decodeInput(
        map['privateStoreId'],
        pulumi.decodeString,
      ),
      subscriptions: pulumi.decodeOptionalInput(
        map['subscriptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
