// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerservice_get_mesh_membership_args_doc}
/// Arguments for getMeshMembership.
/// {@endtemplate}
/// {@macro pulumi_containerservice_get_mesh_membership_args_doc}
class const GetMeshMembershipArgs({
  /// The name of the mesh membership.
  required final pulumi.Input<String> meshMembershipName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the managed cluster resource.
  required final pulumi.Input<String> resourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'meshMembershipName': meshMembershipName,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      meshMembershipName: pulumi.decodeInput(
        map['meshMembershipName'],
        pulumi.decodeString,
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
