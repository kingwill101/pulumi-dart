// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azuresphere_get_deployment_args_doc}
/// Arguments for getDeployment.
/// {@endtemplate}
/// {@macro pulumi_azuresphere_get_deployment_args_doc}
class const GetDeploymentArgs({
  /// Name of catalog
  required final pulumi.Input<String> catalogName,

  /// Deployment name. Use .default for deployment creation and to get the current deployment for the associated device group.
  required final pulumi.Input<String> deploymentName,

  /// Name of device group.
  required final pulumi.Input<String> deviceGroupName,

  /// Name of product.
  required final pulumi.Input<String> productName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogName': catalogName,
      'deploymentName': deploymentName,
      'deviceGroupName': deviceGroupName,
      'productName': productName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      deploymentName: pulumi.decodeInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      deviceGroupName: pulumi.decodeInput(
        map['deviceGroupName'],
        pulumi.decodeString,
      ),
      productName: pulumi.decodeInput(map['productName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
