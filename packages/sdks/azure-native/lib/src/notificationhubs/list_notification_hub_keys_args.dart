// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_notificationhubs_list_notification_hub_keys_args_doc}
/// Arguments for listNotificationHubKeys.
/// {@endtemplate}
/// {@macro pulumi_notificationhubs_list_notification_hub_keys_args_doc}
class const ListNotificationHubKeysArgs({
  /// Authorization Rule Name
  required final pulumi.Input<String> authorizationRuleName,

  /// Namespace name
  required final pulumi.Input<String> namespaceName,

  /// Notification Hub name
  required final pulumi.Input<String> notificationHubName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationRuleName': authorizationRuleName,
      'namespaceName': namespaceName,
      'notificationHubName': notificationHubName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationRuleName: pulumi.decodeInput(
        map['authorizationRuleName'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      notificationHubName: pulumi.decodeInput(
        map['notificationHubName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
