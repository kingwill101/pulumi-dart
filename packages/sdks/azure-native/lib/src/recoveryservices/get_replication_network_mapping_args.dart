// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_get_replication_network_mapping_args_doc}
/// Arguments for getReplicationNetworkMapping.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_get_replication_network_mapping_args_doc}
class const GetReplicationNetworkMappingArgs({
  /// Primary fabric name.
  required final pulumi.Input<String> fabricName,

  /// Network mapping name.
  required final pulumi.Input<String> networkMappingName,

  /// Primary network name.
  required final pulumi.Input<String> networkName,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'networkMappingName': networkMappingName,
      'networkName': networkName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      networkMappingName: pulumi.decodeInput(
        map['networkMappingName'],
        pulumi.decodeString,
      ),
      networkName: pulumi.decodeInput(map['networkName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
