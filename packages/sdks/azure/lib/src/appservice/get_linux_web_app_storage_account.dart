// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLinuxWebAppStorageAccount({
  /// The Access key for the storage account.
  required final pulumi.Input<String> accessKey,

  /// The Name of the Storage Account.
  required final pulumi.Input<String> accountName,

  /// The path at which to mount the Storage Share.
  required final pulumi.Input<String> mountPath,

  /// The name of this Linux Web App.
  required final pulumi.Input<String> name,

  /// The Name of the File Share or Container Name for Blob storage.
  required final pulumi.Input<String> shareName,

  /// The Azure Storage Type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': accessKey,
      'accountName': accountName,
      'mountPath': mountPath,
      'name': name,
      'shareName': shareName,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeInput(map['accessKey'], pulumi.decodeString),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      mountPath: pulumi.decodeInput(map['mountPath'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
