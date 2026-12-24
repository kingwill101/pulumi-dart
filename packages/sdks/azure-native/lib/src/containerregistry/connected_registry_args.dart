// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'garbage_collection_properties.dart';
import 'logging_properties.dart';
import 'parent_properties.dart';

/// {@template pulumi_containerregistry_connected_registry_args_doc}
/// The set of arguments for ConnectedRegistry.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_connected_registry_args_doc}
class const ConnectedRegistryArgs({
  /// The list of the ACR token resource IDs used to authenticate clients to the connected registry.
  final pulumi.Input<List<String>?>? clientTokenIds,

  /// The name of the connected registry.
  final pulumi.Input<String?>? connectedRegistryName,

  /// The garbage collection properties of the connected registry.
  final pulumi.Input<GarbageCollectionProperties?>? garbageCollection,

  /// The logging properties of the connected registry.
  final pulumi.Input<LoggingProperties?>? logging,

  /// The mode of the connected registry resource that indicates the permissions of the registry.
  required final pulumi.Input<dynamic> mode,

  /// The list of notifications subscription information for the connected registry.
  final pulumi.Input<List<String>?>? notificationsList,

  /// The parent of the connected registry.
  required final pulumi.Input<ParentProperties> parent,

  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientTokenIds': ?clientTokenIds,
      'connectedRegistryName': ?connectedRegistryName,
      'garbageCollection':
          ?pulumi.Input.mapOptionalInputValue<
            GarbageCollectionProperties,
            Map<String, dynamic>
          >(garbageCollection, (value) => value.toMap()),
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            LoggingProperties,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'mode': mode,
      'notificationsList': ?notificationsList,
      'parent':
          pulumi.Input.mapInputValue<ParentProperties, Map<String, dynamic>>(
            parent,
            (value) => value.toMap(),
          ),
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientTokenIds: pulumi.decodeOptionalInput(
        map['clientTokenIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectedRegistryName: pulumi.decodeOptionalInput(
        map['connectedRegistryName'],
        pulumi.decodeString,
      ),
      garbageCollection: pulumi.decodeOptionalObjectInput(
        map['garbageCollection'],
        GarbageCollectionProperties.fromMap,
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        LoggingProperties.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], (value) => value),
      notificationsList: pulumi.decodeOptionalInput(
        map['notificationsList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parent: pulumi.decodeObjectInput(map['parent'], ParentProperties.fromMap),
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
