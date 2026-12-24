// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// An image resource belonging to a catalog resource.
class const ImageResponse({
  /// The image component id.
  required final pulumi.Input<String> componentId,

  /// The image description.
  required final pulumi.Input<String> description,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// Image as a UTF-8 encoded base 64 string on image create. This field contains the image URI on image reads.
  final pulumi.Input<String?>? image,

  /// Image ID
  final pulumi.Input<String?>? imageId,

  /// Image name
  required final pulumi.Input<String> imageName,

  /// The image type.
  required final pulumi.Input<String> imageType,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,

  /// Regional data boundary for an image
  final pulumi.Input<String?>? regionalDataBoundary,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,

  /// Location the image
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'componentId': componentId,
      'description': description,
      'id': id,
      'image': ?image,
      'imageId': ?imageId,
      'imageName': imageName,
      'imageType': imageType,
      'name': name,
      'provisioningState': provisioningState,
      'regionalDataBoundary': ?regionalDataBoundary,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      componentId: pulumi.decodeInput(map['componentId'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      imageName: pulumi.decodeInput(map['imageName'], pulumi.decodeString),
      imageType: pulumi.decodeInput(map['imageType'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      regionalDataBoundary: pulumi.decodeOptionalInput(
        map['regionalDataBoundary'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
