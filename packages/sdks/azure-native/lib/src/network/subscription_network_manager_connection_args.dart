// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_subscription_network_manager_connection_args_doc}
/// The set of arguments for SubscriptionNetworkManagerConnection.
/// {@endtemplate}
/// {@macro pulumi_network_subscription_network_manager_connection_args_doc}
class const SubscriptionNetworkManagerConnectionArgs({
  /// A description of the network manager connection.
  final pulumi.Input<String?>? description,

  /// Name for the network manager connection.
  final pulumi.Input<String?>? networkManagerConnectionName,

  /// Network Manager Id.
  final pulumi.Input<String?>? networkManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'networkManagerConnectionName': ?networkManagerConnectionName,
      'networkManagerId': ?networkManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      networkManagerConnectionName: pulumi.decodeOptionalInput(
        map['networkManagerConnectionName'],
        pulumi.decodeString,
      ),
      networkManagerId: pulumi.decodeOptionalInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}
