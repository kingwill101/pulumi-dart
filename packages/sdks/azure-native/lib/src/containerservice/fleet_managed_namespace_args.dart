// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_managed_namespace_properties.dart';

/// {@template pulumi_containerservice_fleet_managed_namespace_args_doc}
/// The set of arguments for FleetManagedNamespace.
/// {@endtemplate}
/// {@macro pulumi_containerservice_fleet_managed_namespace_args_doc}
class const FleetManagedNamespaceArgs({
  /// The name of the Fleet resource.
  required final pulumi.Input<String> fleetName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the fleet managed namespace resource.
  final pulumi.Input<String?>? managedNamespaceName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<FleetManagedNamespaceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fleetName': fleetName,
      'location': ?location,
      'managedNamespaceName': ?managedNamespaceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            FleetManagedNamespaceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fleetName: pulumi.decodeInput(map['fleetName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedNamespaceName: pulumi.decodeOptionalInput(
        map['managedNamespaceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        FleetManagedNamespaceProperties.fromMap,
      ),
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
