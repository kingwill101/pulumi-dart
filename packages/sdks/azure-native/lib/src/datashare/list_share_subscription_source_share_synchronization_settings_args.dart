// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_list_share_subscription_source_share_synchronization_settings_args_doc}
/// Arguments for listShareSubscriptionSourceShareSynchronizationSettings.
/// {@endtemplate}
/// {@macro pulumi_datashare_list_share_subscription_source_share_synchronization_settings_args_doc}
class const ListShareSubscriptionSourceShareSynchronizationSettingsArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the shareSubscription.
  required final pulumi.Input<String> shareSubscriptionName,

  /// Continuation token
  final pulumi.Input<String?>? skipToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'shareSubscriptionName': shareSubscriptionName,
      'skipToken': ?skipToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      shareSubscriptionName: pulumi.decodeInput(
        map['shareSubscriptionName'],
        pulumi.decodeString,
      ),
      skipToken: pulumi.decodeOptionalInput(
        map['skipToken'],
        pulumi.decodeString,
      ),
    );
  }
}
