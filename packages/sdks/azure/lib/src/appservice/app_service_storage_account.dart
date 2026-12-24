// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppServiceStorageAccount({
  /// The access key for the storage account.
  required final pulumi.Input<String> accessKey,

  /// The name of the storage account.
  required final pulumi.Input<String> accountName,

  /// The path to mount the storage within the site's runtime environment.
  final pulumi.Input<String?>? mountPath,

  /// The name of the storage account identifier.
  required final pulumi.Input<String> name,

  /// The name of the file share (container name, for Blob storage).
  required final pulumi.Input<String> shareName,

  /// The type of storage. Possible values are `AzureBlob` and `AzureFiles`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': accessKey,
      'accountName': accountName,
      'mountPath': ?mountPath,
      'name': name,
      'shareName': shareName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeInput(map['accessKey'], pulumi.decodeString),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
