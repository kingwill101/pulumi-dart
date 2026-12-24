// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of the Azure File volume. Azure File shares are mounted as volumes.
class const AzureFileVolumeResponse({
  /// The flag indicating whether the Azure File shared mounted as a volume is read-only.
  final pulumi.Input<bool?>? readOnly,

  /// The name of the Azure File share to be mounted as a volume.
  required final pulumi.Input<String> shareName,

  /// The storage account access key used to access the Azure File share.
  final pulumi.Input<String?>? storageAccountKey,

  /// The reference to the storage account access key used to access the Azure File share.
  final pulumi.Input<String?>? storageAccountKeyReference,

  /// The name of the storage account that contains the Azure File share.
  required final pulumi.Input<String> storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'readOnly': ?readOnly,
      'shareName': shareName,
      'storageAccountKey': ?storageAccountKey,
      'storageAccountKeyReference': ?storageAccountKeyReference,
      'storageAccountName': storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      readOnly: pulumi.decodeOptionalInput(map['readOnly'], pulumi.decodeBool),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
      storageAccountKey: pulumi.decodeOptionalInput(
        map['storageAccountKey'],
        pulumi.decodeString,
      ),
      storageAccountKeyReference: pulumi.decodeOptionalInput(
        map['storageAccountKeyReference'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeInput(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
