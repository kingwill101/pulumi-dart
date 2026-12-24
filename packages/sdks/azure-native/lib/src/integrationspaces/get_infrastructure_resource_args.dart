// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_integrationspaces_get_infrastructure_resource_args_doc}
/// Arguments for getInfrastructureResource.
/// {@endtemplate}
/// {@macro pulumi_integrationspaces_get_infrastructure_resource_args_doc}
class const GetInfrastructureResourceArgs({
  /// The name of the infrastructure resource in the space.
  required final pulumi.Input<String> infrastructureResourceName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the space
  required final pulumi.Input<String> spaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'infrastructureResourceName': infrastructureResourceName,
      'resourceGroupName': resourceGroupName,
      'spaceName': spaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      infrastructureResourceName: pulumi.decodeInput(
        map['infrastructureResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      spaceName: pulumi.decodeInput(map['spaceName'], pulumi.decodeString),
    );
  }
}
