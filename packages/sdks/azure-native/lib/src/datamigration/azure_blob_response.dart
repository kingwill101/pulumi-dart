// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';

/// Azure Blob Details
class const AzureBlobResponse({
  /// Storage Account Key.
  final pulumi.Input<String?>? accountKey,

  /// Authentication type used for accessing Azure Blob Storage.
  final pulumi.Input<String?>? authType,

  /// Blob container name where backups are stored.
  final pulumi.Input<String?>? blobContainerName,

  /// Identity details for authentication using a Managed Identity.
  final pulumi.Input<ManagedServiceIdentityResponse?>? identity,

  /// Resource Id of the storage account where backups are stored.
  final pulumi.Input<String?>? storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'authType': ?authType,
      'blobContainerName': ?blobContainerName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'storageAccountResourceId': ?storageAccountResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      authType: pulumi.decodeOptionalInput(
        map['authType'],
        pulumi.decodeString,
      ),
      blobContainerName: pulumi.decodeOptionalInput(
        map['blobContainerName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
