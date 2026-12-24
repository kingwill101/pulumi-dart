// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model that represents the Customer Managed Storage for an Experiment.
class const CustomerDataStoragePropertiesResponse({
  /// Name of the Azure Blob Storage container to use or create.
  final pulumi.Input<String?>? blobContainerName,

  /// ARM Resource ID of the Storage account to use for Customer Data storage.
  final pulumi.Input<String?>? storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobContainerName': ?blobContainerName,
      'storageAccountResourceId': ?storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobContainerName: pulumi.decodeOptionalInput(
        map['blobContainerName'],
        pulumi.decodeString,
      ),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
