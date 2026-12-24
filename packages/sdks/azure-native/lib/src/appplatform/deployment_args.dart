// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'deployment_resource_properties.dart';
import 'sku.dart';

/// {@template pulumi_appplatform_deployment_args_doc}
/// The set of arguments for Deployment.
/// {@endtemplate}
/// {@macro pulumi_appplatform_deployment_args_doc}
class const DeploymentArgs({
  /// The name of the App resource.
  required final pulumi.Input<String> appName,

  /// The name of the Deployment resource.
  final pulumi.Input<String?>? deploymentName,

  /// Properties of the Deployment resource
  final pulumi.Input<DeploymentResourceProperties?>? properties,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Service resource.
  required final pulumi.Input<String> serviceName,

  /// Sku of the Deployment resource
  final pulumi.Input<Sku?>? sku,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appName': appName,
      'deploymentName': ?deploymentName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DeploymentResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'sku': ?pulumi.Input.mapOptionalInputValue<Sku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appName: pulumi.decodeInput(map['appName'], pulumi.decodeString),
      deploymentName: pulumi.decodeOptionalInput(
        map['deploymentName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DeploymentResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], Sku.fromMap),
    );
  }
}
