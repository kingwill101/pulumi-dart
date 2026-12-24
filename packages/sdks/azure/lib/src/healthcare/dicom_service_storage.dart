// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DicomServiceStorage({
  /// The filesystem name of connected storage account. Changing this forces a new Healthcare DICOM Service to be created.
  required final pulumi.Input<String> fileSystemName,

  /// The resource ID of connected storage account. Changing this forces a new Healthcare DICOM Service to be created.
  ///
  /// &gt; **Note:** The `isHnsEnabled` needs to be set to `true` for the storage account to be used with the Healthcare DICOM Service.
  required final pulumi.Input<String> storageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fileSystemName': fileSystemName,
      'storageAccountId': storageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileSystemName: pulumi.decodeInput(
        map['fileSystemName'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
