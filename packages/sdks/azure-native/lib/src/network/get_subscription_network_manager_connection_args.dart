// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_subscription_network_manager_connection_args_doc}
/// Arguments for getSubscriptionNetworkManagerConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_subscription_network_manager_connection_args_doc}
class const GetSubscriptionNetworkManagerConnectionArgs({
  /// Name for the network manager connection.
  required final pulumi.Input<String> networkManagerConnectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkManagerConnectionName': networkManagerConnectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkManagerConnectionName: pulumi.decodeInput(
        map['networkManagerConnectionName'],
        pulumi.decodeString,
      ),
    );
  }
}
