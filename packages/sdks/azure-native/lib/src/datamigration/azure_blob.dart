// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'auth_type.dart';
import 'managed_service_identity.dart';

/// Azure Blob Details
class const AzureBlob({
  /// Storage Account Key.
  final pulumi.Input<String?>? accountKey,

  /// Authentication type used for accessing Azure Blob Storage.
  final pulumi.Input<AuthType?>? authType,

  /// Blob container name where backups are stored.
  final pulumi.Input<String?>? blobContainerName,

  /// Identity details for authentication using a Managed Identity.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Resource Id of the storage account where backups are stored.
  final pulumi.Input<String?>? storageAccountResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'authType': ?pulumi.Input.mapOptionalInputValue<AuthType, String>(
        authType,
        (value) => value.wireValue,
      ),
      'blobContainerName': ?blobContainerName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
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
      authType: pulumi.decodeEnumOptionalInput(
        map['authType'],
        AuthType.fromValue,
      ),
      blobContainerName: pulumi.decodeOptionalInput(
        map['blobContainerName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      storageAccountResourceId: pulumi.decodeOptionalInput(
        map['storageAccountResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
