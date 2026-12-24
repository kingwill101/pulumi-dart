// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A2A disk input details.
class const A2AVmDiskInputDetails({
  /// The disk Uri.
  required final pulumi.Input<String> diskUri,

  /// The primary staging storage account Id.
  required final pulumi.Input<String> primaryStagingAzureStorageAccountId,

  /// The recovery VHD storage account Id.
  required final pulumi.Input<String> recoveryAzureStorageAccountId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskUri': diskUri,
      'primaryStagingAzureStorageAccountId':
          primaryStagingAzureStorageAccountId,
      'recoveryAzureStorageAccountId': recoveryAzureStorageAccountId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskUri: pulumi.decodeInput(map['diskUri'], pulumi.decodeString),
      primaryStagingAzureStorageAccountId: pulumi.decodeInput(
        map['primaryStagingAzureStorageAccountId'],
        pulumi.decodeString,
      ),
      recoveryAzureStorageAccountId: pulumi.decodeInput(
        map['recoveryAzureStorageAccountId'],
        pulumi.decodeString,
      ),
    );
  }
}
