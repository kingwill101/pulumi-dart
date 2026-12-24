// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestack_get_linked_subscription_args_doc}
/// Arguments for getLinkedSubscription.
/// {@endtemplate}
/// {@macro pulumi_azurestack_get_linked_subscription_args_doc}
class const GetLinkedSubscriptionArgs({
  /// Name of the Linked Subscription resource.
  required final pulumi.Input<String> linkedSubscriptionName,

  /// Name of the resource group.
  required final pulumi.Input<String> resourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedSubscriptionName': linkedSubscriptionName,
      'resourceGroup': resourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedSubscriptionName: pulumi.decodeInput(
        map['linkedSubscriptionName'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
