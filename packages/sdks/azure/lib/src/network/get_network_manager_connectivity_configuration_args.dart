// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_network_manager_connectivity_configuration_get_network_manager_connectivity_configuration_args_doc}
/// Arguments for getNetworkManagerConnectivityConfiguration.
/// {@endtemplate}
/// {@macro pulumi_network_get_network_manager_connectivity_configuration_get_network_manager_connectivity_configuration_args_doc}
class const GetNetworkManagerConnectivityConfigurationArgs({
  /// The name of this Network Manager Connectivity Configuration.
  required final pulumi.Input<String> name,

  /// The ID of the Network Manager.
  required final pulumi.Input<String> networkManagerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'networkManagerId': networkManagerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      networkManagerId: pulumi.decodeInput(
        map['networkManagerId'],
        pulumi.decodeString,
      ),
    );
  }
}
