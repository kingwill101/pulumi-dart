// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This type describes a volume provided by an Azure Files file share.
class const VolumeProviderParametersAzureFileResponse({
  /// Access key of the Azure storage account for the File Share.
  final pulumi.Input<String?>? accountKey,

  /// Name of the Azure storage account for the File Share.
  required final pulumi.Input<String> accountName,

  /// Name of the Azure Files file share that provides storage for the volume.
  required final pulumi.Input<String> shareName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'accountName': accountName,
      'shareName': shareName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      shareName: pulumi.decodeInput(map['shareName'], pulumi.decodeString),
    );
  }
}
