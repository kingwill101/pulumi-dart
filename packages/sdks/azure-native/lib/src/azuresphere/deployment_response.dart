// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'image_response.dart';
import 'system_data_response.dart';

/// An deployment resource belonging to a device group resource.
class const DeploymentResponse({
  /// Images deployed
  final pulumi.Input<List<ImageResponse>?>? deployedImages,

  /// Deployment date UTC
  required final pulumi.Input<String> deploymentDateUtc,

  /// Deployment ID
  final pulumi.Input<String?>? deploymentId,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployedImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<ImageResponse>,
            List<Map<String, dynamic>>
          >(
            deployedImages,
            (value) =>
                pulumi.Input.encodeList<ImageResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'deploymentDateUtc': deploymentDateUtc,
      'deploymentId': ?deploymentId,
      'id': id,
      'name': name,
      'provisioningState': provisioningState,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployedImages: pulumi.decodeOptionalInput(
        map['deployedImages'],
        (value) => pulumi.decodeObjectList(value, ImageResponse.fromMap),
      ),
      deploymentDateUtc: pulumi.decodeInput(
        map['deploymentDateUtc'],
        pulumi.decodeString,
      ),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
