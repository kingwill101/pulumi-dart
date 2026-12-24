// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datashare_get_scheduled_trigger_args_doc}
/// Arguments for getScheduledTrigger.
/// {@endtemplate}
/// {@macro pulumi_datashare_get_scheduled_trigger_args_doc}
class const GetScheduledTriggerArgs({
  /// The name of the share account.
  required final pulumi.Input<String> accountName,

  /// The resource group name.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the shareSubscription.
  required final pulumi.Input<String> shareSubscriptionName,

  /// The name of the trigger.
  required final pulumi.Input<String> triggerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'resourceGroupName': resourceGroupName,
      'shareSubscriptionName': shareSubscriptionName,
      'triggerName': triggerName,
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
      triggerName: pulumi.decodeInput(map['triggerName'], pulumi.decodeString),
    );
  }
}
