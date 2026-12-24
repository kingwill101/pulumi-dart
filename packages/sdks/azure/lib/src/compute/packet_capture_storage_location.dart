// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PacketCaptureStorageLocation({
  /// A valid local path on the target Virtual Machine. Must include the name of the capture file (*.cap). For Linux Virtual Machines it must start with `/var/captures`.
  final pulumi.Input<String?>? filePath,

  /// The ID of the storage account where the packet capture sessions should be saved to.
  ///
  /// &gt; **Note:** At least one of `filePath` or `storageAccountId` must be specified.
  final pulumi.Input<String?>? storageAccountId,

  /// The URI of the storage path where the packet capture sessions are saved to.
  final pulumi.Input<String?>? storagePath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filePath': ?filePath,
      'storageAccountId': ?storageAccountId,
      'storagePath': ?storagePath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filePath: pulumi.decodeOptionalInput(
        map['filePath'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storagePath: pulumi.decodeOptionalInput(
        map['storagePath'],
        pulumi.decodeString,
      ),
    );
  }
}
