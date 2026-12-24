// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_assigned_service_identity.dart';

/// {@template pulumi_deviceregistry_schema_registry_args_doc}
/// The set of arguments for SchemaRegistry.
/// {@endtemplate}
/// {@macro pulumi_deviceregistry_schema_registry_args_doc}
class const SchemaRegistryArgs({
  /// Human-readable description of the schema registry.
  final pulumi.Input<String?>? description,

  /// Human-readable display name.
  final pulumi.Input<String?>? displayName,

  /// The managed service identities assigned to this resource.
  final pulumi.Input<SystemAssignedServiceIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Schema registry namespace. Uniquely identifies a schema registry within a tenant.
  required final pulumi.Input<String> namespace,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Schema registry name parameter.
  final pulumi.Input<String?>? schemaRegistryName,

  /// The Storage Account's Container URL where schemas will be stored.
  required final pulumi.Input<String> storageAccountContainerUrl,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            SystemAssignedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'namespace': namespace,
      'resourceGroupName': resourceGroupName,
      'schemaRegistryName': ?schemaRegistryName,
      'storageAccountContainerUrl': storageAccountContainerUrl,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        SystemAssignedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schemaRegistryName: pulumi.decodeOptionalInput(
        map['schemaRegistryName'],
        pulumi.decodeString,
      ),
      storageAccountContainerUrl: pulumi.decodeInput(
        map['storageAccountContainerUrl'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
