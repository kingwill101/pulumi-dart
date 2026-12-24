// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datafactory_get_trigger_event_subscription_status_args_doc}
/// Arguments for getTriggerEventSubscriptionStatus.
/// {@endtemplate}
/// {@macro pulumi_datafactory_get_trigger_event_subscription_status_args_doc}
class const GetTriggerEventSubscriptionStatusArgs({
  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The trigger name.
  required final pulumi.Input<String> triggerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'factoryName': factoryName,
      'resourceGroupName': resourceGroupName,
      'triggerName': triggerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      triggerName: pulumi.decodeInput(map['triggerName'], pulumi.decodeString),
    );
  }
}
