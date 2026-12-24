// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_integrationspaces_infrastructure_resource_args_doc}
/// The set of arguments for InfrastructureResource.
/// {@endtemplate}
/// {@macro pulumi_integrationspaces_infrastructure_resource_args_doc}
class const InfrastructureResourceArgs({
  /// The name of the infrastructure resource in the space.
  final pulumi.Input<String?>? infrastructureResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The id of the infrastructure resource.
  required final pulumi.Input<String> resourceId,

  /// The type of the infrastructure resource.
  required final pulumi.Input<String> resourceType,

  /// The name of the space
  required final pulumi.Input<String> spaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infrastructureResourceName': ?infrastructureResourceName,
      'resourceGroupName': resourceGroupName,
      'resourceId': resourceId,
      'resourceType': resourceType,
      'spaceName': spaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infrastructureResourceName: pulumi.decodeOptionalInput(
        map['infrastructureResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeInput(map['resourceId'], pulumi.decodeString),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      spaceName: pulumi.decodeInput(map['spaceName'], pulumi.decodeString),
    );
  }
}
