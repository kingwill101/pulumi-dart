// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_network_manager_subscription_connection_network_manager_subscription_connection_args_doc}
/// The set of arguments for NetworkManagerSubscriptionConnection.
/// {@endtemplate}
/// {@macro pulumi_network_network_manager_subscription_connection_network_manager_subscription_connection_args_doc}
class const NetworkManagerSubscriptionConnectionArgs({
  /// A description of the Network Manager Subscription Connection.
  final pulumi.Input<String?>? description,

  /// Specifies the name which should be used for this Network Subscription Network Manager Connection. Changing this forces a new Network Subscription Network Manager Connection to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Network Manager which the Subscription is connected to.
  required final pulumi.Input<String> networkManagerId,

  /// Specifies the ID of the target Subscription. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'name': ?name,
      'networkManagerId': networkManagerId,
      'subscriptionId': subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
