// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication info when auth_type is azureBlobStorageSinkConnector
class const AzureBlobStorageSinkConnectorServiceInfoResponse({
  /// The connector service type.
  /// Expected value is 'AzureBlobStorageSinkConnector'.
  required final pulumi.Input<String> connectorServiceType,

  /// Azure Blob Storage Account Key
  final pulumi.Input<String?>? storageAccountKey,

  /// Azure Blob Storage Account Name
  final pulumi.Input<String?>? storageAccountName,

  /// Azure Blob Storage Account Container Name
  final pulumi.Input<String?>? storageContainerName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorServiceType': connectorServiceType,
      'storageAccountKey': ?storageAccountKey,
      'storageAccountName': ?storageAccountName,
      'storageContainerName': ?storageContainerName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorServiceType: pulumi.decodeInput(
        map['connectorServiceType'],
        pulumi.decodeString,
      ),
      storageAccountKey: pulumi.decodeOptionalInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptionalInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      storageContainerName: pulumi.decodeOptionalInput(
        map['storageContainerName'],
        pulumi.decodeString,
      ),
    );
  }
}
