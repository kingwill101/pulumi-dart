// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterDiagnosticsConfig({
  /// The Blob Endpoint of the Storage Account.
  required final pulumi.Input<String> blobEndpoint,

  /// The protected diagnostics storage key name, such as `StorageAccountKey1`.
  required final pulumi.Input<String> protectedAccountKeyName,

  /// The Queue Endpoint of the Storage Account.
  required final pulumi.Input<String> queueEndpoint,

  /// The name of the Storage Account where the Diagnostics should be sent to.
  required final pulumi.Input<String> storageAccountName,

  /// The Table Endpoint of the Storage Account.
  required final pulumi.Input<String> tableEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobEndpoint': blobEndpoint,
      'protectedAccountKeyName': protectedAccountKeyName,
      'queueEndpoint': queueEndpoint,
      'storageAccountName': storageAccountName,
      'tableEndpoint': tableEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobEndpoint: pulumi.decodeInput(
        map['blobEndpoint'],
        pulumi.decodeString,
      ),
      protectedAccountKeyName: pulumi.decodeInput(
        map['protectedAccountKeyName'],
        pulumi.decodeString,
      ),
      queueEndpoint: pulumi.decodeInput(
        map['queueEndpoint'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
      tableEndpoint: pulumi.decodeInput(
        map['tableEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
