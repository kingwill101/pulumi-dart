// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'namespace_properties.dart';

/// {@template pulumi_containerservice_managed_namespace_args_doc}
/// The set of arguments for ManagedNamespace.
/// {@endtemplate}
/// {@macro pulumi_containerservice_managed_namespace_args_doc}
class const ManagedNamespaceArgs({
  /// The location of the namespace.
  final pulumi.Input<String?>? location,

  /// The name of the managed namespace.
  final pulumi.Input<String?>? managedNamespaceName,

  /// Properties of a namespace.
  final pulumi.Input<NamespaceProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,

  /// The tags to be persisted on the managed cluster namespace.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'managedNamespaceName': ?managedNamespaceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            NamespaceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        NamespaceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
