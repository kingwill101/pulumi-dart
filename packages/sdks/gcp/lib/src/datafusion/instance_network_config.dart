// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_network_config_private_service_connect_config.dart';

class const InstanceNetworkConfig({
  /// Optional. Type of connection for establishing private IP connectivity between the Data Fusion customer project VPC and
  /// the corresponding tenant project from a predefined list of available connection modes.
  /// If this field is unspecified for a private instance, VPC peering is used.
  /// Possible values are: `VPC_PEERING`, `PRIVATE_SERVICE_CONNECT_INTERFACES`.
  final pulumi.Input<String?>? connectionType,

  /// The IP range in CIDR notation to use for the managed Data Fusion instance
  /// nodes. This range must not overlap with any other ranges used in the Data Fusion instance network.
  final pulumi.Input<String?>? ipAllocation,

  /// Name of the network in the project with which the tenant project
  /// will be peered for executing pipelines. In case of shared VPC where the network resides in another host
  /// project the network should specified in the form of projects/{host-project-id}/global/networks/{network}
  final pulumi.Input<String?>? network,

  /// Optional. Configuration for Private Service Connect.
  /// This is required only when using connection type PRIVATE_SERVICE_CONNECT_INTERFACES.
  /// Structure is documented below.
  final pulumi.Input<InstanceNetworkConfigPrivateServiceConnectConfig?>?
  privateServiceConnectConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionType': ?connectionType,
      'ipAllocation': ?ipAllocation,
      'network': ?network,
      'privateServiceConnectConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceNetworkConfigPrivateServiceConnectConfig,
            Map<String, dynamic>
          >(privateServiceConnectConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionType: pulumi.decodeOptionalInput(
        map['connectionType'],
        pulumi.decodeString,
      ),
      ipAllocation: pulumi.decodeOptionalInput(
        map['ipAllocation'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      privateServiceConnectConfig: pulumi.decodeOptionalObjectInput(
        map['privateServiceConnectConfig'],
        InstanceNetworkConfigPrivateServiceConnectConfig.fromMap,
      ),
    );
  }
}
