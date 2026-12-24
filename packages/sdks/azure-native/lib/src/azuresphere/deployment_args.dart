// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image.dart';

/// {@template pulumi_azuresphere_deployment_args_doc}
/// The set of arguments for Deployment.
/// {@endtemplate}
/// {@macro pulumi_azuresphere_deployment_args_doc}
class const DeploymentArgs({
  /// Name of catalog
  required final pulumi.Input<String> catalogName,

  /// Images deployed
  final pulumi.Input<List<Image>?>? deployedImages,

  /// Deployment ID
  final pulumi.Input<String?>? deploymentId,

  /// Deployment name. Use .default for deployment creation and to get the current deployment for the associated device group.
  final pulumi.Input<String?>? deploymentName,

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
      'deployedImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<Image>,
            List<Map<String, dynamic>>
          >(
            deployedImages,
            (value) => pulumi.Input.encodeList<Image, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'deploymentId': ?deploymentId,
      'deploymentName': ?deploymentName,
      'deviceGroupName': deviceGroupName,
      'productName': productName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogName: pulumi.decodeInput(map['catalogName'], pulumi.decodeString),
      deployedImages: pulumi.decodeOptionalInput(
        map['deployedImages'],
        (value) => pulumi.decodeObjectList(value, Image.fromMap),
      ),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      deploymentName: pulumi.decodeOptionalInput(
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
