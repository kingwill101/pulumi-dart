// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDeployment.
class const GetDeploymentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Images deployed
  final List<ImageResponse>? deployedImages,

  /// Deployment date UTC
  final String? deploymentDateUtc,

  /// Deployment ID
  final String? deploymentId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deployedImages': ?switch (deployedImages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ImageResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'deploymentDateUtc': ?deploymentDateUtc,
      'deploymentId': ?deploymentId,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deployedImages: pulumi.decodeOptional(
        map['deployedImages'],
        (value) => pulumi.decodeObjectList(value, ImageResponse.fromMap),
      ),
      deploymentDateUtc: pulumi.decodeOptional(
        map['deploymentDateUtc'],
        pulumi.decodeString,
      ),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
