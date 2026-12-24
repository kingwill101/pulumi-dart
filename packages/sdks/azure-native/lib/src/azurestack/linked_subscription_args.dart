// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestack_linked_subscription_args_doc}
/// The set of arguments for LinkedSubscription.
/// {@endtemplate}
/// {@macro pulumi_azurestack_linked_subscription_args_doc}
class const LinkedSubscriptionArgs({
  /// The identifier associated with the device subscription.
  required final pulumi.Input<String> linkedSubscriptionId,

  /// Name of the Linked Subscription resource.
  final pulumi.Input<String?>? linkedSubscriptionName,

  /// Location of the resource.
  final pulumi.Input<dynamic>? location,

  /// The identifier associated with the device registration.
  required final pulumi.Input<String> registrationResourceId,

  /// Name of the resource group.
  required final pulumi.Input<String> resourceGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'linkedSubscriptionId': linkedSubscriptionId,
      'linkedSubscriptionName': ?linkedSubscriptionName,
      'location': ?location,
      'registrationResourceId': registrationResourceId,
      'resourceGroup': resourceGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      linkedSubscriptionId: pulumi.decodeInput(
        map['linkedSubscriptionId'],
        pulumi.decodeString,
      ),
      linkedSubscriptionName: pulumi.decodeOptionalInput(
        map['linkedSubscriptionName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(map['location'], (value) => value),
      registrationResourceId: pulumi.decodeInput(
        map['registrationResourceId'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
    );
  }
}
