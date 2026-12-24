// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinuxFunctionAppSlotStorageAccount({
  /// The Access key for the storage account.
  required final pulumi.Input<String> accessKey,

  /// The Name of the Storage Account.
  required final pulumi.Input<String> accountName,

  /// The path at which to mount the storage share.
  final pulumi.Input<String?>? mountPath,

  /// The name which should be used for this Storage Account.
  required final pulumi.Input<String> name,

  /// The Name of the File Share or Container Name for Blob storage.
  required final pulumi.Input<String> shareName,

  /// The Azure Storage Type. Possible values include `AzureFiles` and `AzureBlob`.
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
