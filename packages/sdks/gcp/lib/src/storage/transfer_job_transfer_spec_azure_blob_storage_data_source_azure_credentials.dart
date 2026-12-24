// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobTransferSpecAzureBlobStorageDataSourceAzureCredentials({
  /// Azure shared access signature. See [Grant limited access to Azure Storage resources using shared access signatures (SAS)](https://docs.microsoft.com/en-us/azure/storage/common/storage-sas-overview).
  required final pulumi.Input<String> sasToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sasToken': sasToken};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasToken: pulumi.decodeInput(map['sasToken'], pulumi.decodeString),
    );
  }
}
