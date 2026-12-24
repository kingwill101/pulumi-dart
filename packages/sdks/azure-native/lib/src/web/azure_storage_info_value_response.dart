// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure Files or Blob Storage access information value for dictionary storage.
class const AzureStorageInfoValueResponse({
  /// Access key for the storage account.
  final pulumi.Input<String?>? accessKey,

  /// Name of the storage account.
  final pulumi.Input<String?>? accountName,

  /// Path to mount the storage within the site's runtime environment.
  final pulumi.Input<String?>? mountPath,

  /// Mounting protocol to use for the storage account.
  final pulumi.Input<String?>? protocol,

  /// Name of the file share (container name, for Blob storage).
  final pulumi.Input<String?>? shareName,

  /// State of the storage account.
  required final pulumi.Input<String> state,

  /// Type of storage.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'accountName': ?accountName,
      'mountPath': ?mountPath,
      'protocol': ?protocol,
      'shareName': ?shareName,
      'state': state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptionalInput(
        map['accessKey'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      mountPath: pulumi.decodeOptionalInput(
        map['mountPath'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      shareName: pulumi.decodeOptionalInput(
        map['shareName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
