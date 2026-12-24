// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of Blob StorageClass
class const BlobStorageClassTypePropertiesResponse({
  /// Azure Storage Account Key
  required final pulumi.Input<String> azureStorageAccountKey,

  /// Azure Storage Account Name
  required final pulumi.Input<String> azureStorageAccountName,

  /// Type of a storage class
  /// Expected value is 'Blob'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureStorageAccountKey': azureStorageAccountKey,
      'azureStorageAccountName': azureStorageAccountName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureStorageAccountKey: pulumi.decodeInput(
        map['azureStorageAccountKey'],
        pulumi.decodeString,
      ),
      azureStorageAccountName: pulumi.decodeInput(
        map['azureStorageAccountName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
