// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'create_network_mapping_input_properties.dart';

/// {@template pulumi_recoveryservices_replication_network_mapping_args_doc}
/// The set of arguments for ReplicationNetworkMapping.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_replication_network_mapping_args_doc}
class const ReplicationNetworkMappingArgs({
  /// Primary fabric name.
  required final pulumi.Input<String> fabricName,

  /// Network mapping name.
  final pulumi.Input<String?>? networkMappingName,

  /// Primary network name.
  required final pulumi.Input<String> networkName,

  /// Input properties for creating network mapping.
  required final pulumi.Input<CreateNetworkMappingInputProperties> properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricName': fabricName,
      'networkMappingName': ?networkMappingName,
      'networkName': networkName,
      'properties':
          pulumi.Input.mapInputValue<
            CreateNetworkMappingInputProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricName: pulumi.decodeInput(map['fabricName'], pulumi.decodeString),
      networkMappingName: pulumi.decodeOptionalInput(
        map['networkMappingName'],
        pulumi.decodeString,
      ),
      networkName: pulumi.decodeInput(map['networkName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        CreateNetworkMappingInputProperties.fromMap,
      ),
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
