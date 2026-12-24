// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getImage.
class const GetImageResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The image component id.
  final String? componentId,

  /// The image description.
  final String? description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Image as a UTF-8 encoded base 64 string on image create. This field contains the image URI on image reads.
  final String? image,

  /// Image ID
  final String? imageId,

  /// Image name
  final String? imageName,

  /// The image type.
  final String? imageType,

  /// The name of the resource
  final String? name,

  /// The status of the last operation.
  final String? provisioningState,

  /// Regional data boundary for an image
  final String? regionalDataBoundary,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Location the image
  final String? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'componentId': ?componentId,
      'description': ?description,
      'id': ?id,
      'image': ?image,
      'imageId': ?imageId,
      'imageName': ?imageName,
      'imageType': ?imageType,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'regionalDataBoundary': ?regionalDataBoundary,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      componentId: pulumi.decodeOptional(
        map['componentId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      image: pulumi.decodeOptional(map['image'], pulumi.decodeString),
      imageId: pulumi.decodeOptional(map['imageId'], pulumi.decodeString),
      imageName: pulumi.decodeOptional(map['imageName'], pulumi.decodeString),
      imageType: pulumi.decodeOptional(map['imageType'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      regionalDataBoundary: pulumi.decodeOptional(
        map['regionalDataBoundary'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
    );
  }
}
