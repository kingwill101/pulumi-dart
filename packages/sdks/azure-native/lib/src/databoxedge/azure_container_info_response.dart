// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure container mapping of the endpoint.
class const AzureContainerInfoResponse({
  /// Container name (Based on the data format specified, this represents the name of Azure Files/Page blob/Block blob).
  required final pulumi.Input<String> containerName,

  /// Storage format used for the file represented by the share.
  required final pulumi.Input<String> dataFormat,

  /// ID of the storage account credential used to access storage.
  required final pulumi.Input<String> storageAccountCredentialId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerName': containerName,
      'dataFormat': dataFormat,
      'storageAccountCredentialId': storageAccountCredentialId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerName: pulumi.decodeInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      dataFormat: pulumi.decodeInput(map['dataFormat'], pulumi.decodeString),
      storageAccountCredentialId: pulumi.decodeInput(
        map['storageAccountCredentialId'],
        pulumi.decodeString,
      ),
    );
  }
}
