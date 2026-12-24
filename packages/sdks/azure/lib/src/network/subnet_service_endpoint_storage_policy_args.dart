// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_service_endpoint_storage_policy_definition.dart';

/// {@template pulumi_network_subnet_service_endpoint_storage_policy_subnet_service_endpoint_storage_policy_args_doc}
/// The set of arguments for SubnetServiceEndpointStoragePolicy.
/// {@endtemplate}
/// {@macro pulumi_network_subnet_service_endpoint_storage_policy_subnet_service_endpoint_storage_policy_args_doc}
class const SubnetServiceEndpointStoragePolicyArgs({
  /// A `definition` block as defined below
  final pulumi.Input<List<SubnetServiceEndpointStoragePolicyDefinition>?>?
  definitions,

  /// The Azure Region where the Subnet Service Endpoint Storage Policy should exist. Changing this forces a new Subnet Service Endpoint Storage Policy to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Subnet Service Endpoint Storage Policy. Changing this forces a new Subnet Service Endpoint Storage Policy to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Subnet Service Endpoint Storage Policy should exist. Changing this forces a new Subnet Service Endpoint Storage Policy to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags which should be assigned to the Subnet Service Endpoint Storage Policy.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'definitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubnetServiceEndpointStoragePolicyDefinition>,
            List<Map<String, dynamic>>
          >(
            definitions,
            (value) =>
                pulumi.Input.encodeList<
                  SubnetServiceEndpointStoragePolicyDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      definitions: pulumi.decodeOptionalInput(
        map['definitions'],
        (value) => pulumi.decodeObjectList(
          value,
          SubnetServiceEndpointStoragePolicyDefinition.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
