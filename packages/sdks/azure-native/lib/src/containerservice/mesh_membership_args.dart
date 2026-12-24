// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mesh_membership_properties.dart';

/// {@template pulumi_containerservice_mesh_membership_args_doc}
/// The set of arguments for MeshMembership.
/// {@endtemplate}
/// {@macro pulumi_containerservice_mesh_membership_args_doc}
class const MeshMembershipArgs({
  /// The fully qualified resource ID of the resource that manages this resource. Indicates if this resource is managed by another Azure resource. If this is present, complete mode deployment will not delete the resource if it is removed from the template since it is managed by another resource.
  final pulumi.Input<String?>? managedBy,

  /// The name of the mesh membership.
  final pulumi.Input<String?>? meshMembershipName,

  /// Mesh membership properties of a managed cluster.
  final pulumi.Input<MeshMembershipProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedBy': ?managedBy,
      'meshMembershipName': ?meshMembershipName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MeshMembershipProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      meshMembershipName: pulumi.decodeOptionalInput(
        map['meshMembershipName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MeshMembershipProperties.fromMap,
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
