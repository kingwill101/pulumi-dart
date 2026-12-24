// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_marketplace_list_private_store_new_plans_notifications_args_doc}
/// Arguments for listPrivateStoreNewPlansNotifications.
/// {@endtemplate}
/// {@macro pulumi_marketplace_list_private_store_new_plans_notifications_args_doc}
class const ListPrivateStoreNewPlansNotificationsArgs({
  /// The store ID - must use the tenant ID
  required final pulumi.Input<String> privateStoreId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privateStoreId': privateStoreId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateStoreId: pulumi.decodeInput(
        map['privateStoreId'],
        pulumi.decodeString,
      ),
    );
  }
}
