// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of Azure Storage SMB file share endpoint.
class const AzureStorageSmbFileShareEndpointPropertiesResponse({
  /// A description for the Endpoint.
  final pulumi.Input<String?>? description,

  /// The Endpoint resource type.
  /// Expected value is 'AzureStorageSmbFileShare'.
  required final pulumi.Input<String> endpointType,

  /// The name of the Azure Storage file share.
  required final pulumi.Input<String> fileShareName,

  /// The provisioning state of this resource.
  required final pulumi.Input<String> provisioningState,

  /// The Azure Resource ID of the storage account.
  required final pulumi.Input<String> storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'endpointType': endpointType,
      'fileShareName': fileShareName,
      'provisioningState': provisioningState,
      'storageAccountResourceId': storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      endpointType: pulumi.decodeInput(
        map['endpointType'],
        pulumi.decodeString,
      ),
      fileShareName: pulumi.decodeInput(
        map['fileShareName'],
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
