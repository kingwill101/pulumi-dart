// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource names object for shared storage.
class const SharedStorageResourceNamesResponse({
  /// The full name of the shared storage account. If it is not provided, it will be defaulted to {SID}nfs{guid of 15 chars}.
  final pulumi.Input<String?>? sharedStorageAccountName,

  /// The full name of private end point for the shared storage account. If it is not provided, it will be defaulted to {storageAccountName}_pe
  final pulumi.Input<String?>? sharedStorageAccountPrivateEndPointName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sharedStorageAccountName': ?sharedStorageAccountName,
      'sharedStorageAccountPrivateEndPointName':
          ?sharedStorageAccountPrivateEndPointName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sharedStorageAccountName: pulumi.decodeOptionalInput(
        map['sharedStorageAccountName'],
        pulumi.decodeString,
      ),
      sharedStorageAccountPrivateEndPointName: pulumi.decodeOptionalInput(
        map['sharedStorageAccountPrivateEndPointName'],
        pulumi.decodeString,
      ),
    );
  }
}
