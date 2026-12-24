// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of Azure Storage blob container endpoint.
class const AzureStorageBlobContainerEndpointPropertiesResponse({
  /// The name of the Storage blob container that is the target destination.
  required final pulumi.Input<String> blobContainerName,

  /// A description for the Endpoint.
  final pulumi.Input<String?>? description,

  /// The Endpoint resource type.
  /// Expected value is 'AzureStorageBlobContainer'.
  required final pulumi.Input<String> endpointType,

  /// The provisioning state of this resource.
  required final pulumi.Input<String> provisioningState,

  /// The Azure Resource ID of the storage account that is the target destination.
  required final pulumi.Input<String> storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobContainerName': blobContainerName,
      'description': ?description,
      'endpointType': endpointType,
      'provisioningState': provisioningState,
      'storageAccountResourceId': storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobContainerName: pulumi.decodeInput(
        map['blobContainerName'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      storageAccountResourceId: pulumi.decodeInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
