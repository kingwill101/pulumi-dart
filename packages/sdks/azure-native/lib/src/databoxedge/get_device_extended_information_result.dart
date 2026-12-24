// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDeviceExtendedInformation.
class const GetDeviceExtendedInformationResult({
  /// The name of Channel Integrity Key stored in the Client Key Vault
  final String? channelIntegrityKeyName,

  /// The version of Channel Integrity Key stored in the Client Key Vault
  final String? channelIntegrityKeyVersion,

  /// The Key Vault ARM Id for client secrets
  final String? clientSecretStoreId,

  /// The url to access the Client Key Vault
  final String? clientSecretStoreUrl,

  /// The Container for cloud witness in the storage account.
  final String? cloudWitnessContainerName,

  /// The Cloud Witness Storage account name.
  final String? cloudWitnessStorageAccountName,

  /// The Azure service endpoint of the cloud witness storage account.
  final String? cloudWitnessStorageEndpoint,

  /// Cluster Witness Type
  final String? clusterWitnessType,

  /// Device secrets, will be returned only with ODataFilter $expand=deviceSecrets
  final Map<String, SecretResponse>? deviceSecrets,

  /// The public part of the encryption certificate. Client uses this to encrypt any secret.
  final String? encryptionKey,

  /// The digital signature of encrypted certificate.
  final String? encryptionKeyThumbprint,

  /// The witness location of file share.
  final String? fileShareWitnessLocation,

  /// The username of file share.
  final String? fileShareWitnessUsername,

  /// The path ID that uniquely identifies the object.
  final String? id,

  /// Key vault sync status
  final String? keyVaultSyncStatus,

  /// The object name.
  final String? name,

  /// The Resource ID of the Resource.
  final String? resourceKey,

  /// Metadata pertaining to creation and last modification of DataBoxEdgeDevice
  final SystemDataResponse? systemData,

  /// The hierarchical type of the object.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelIntegrityKeyName': ?channelIntegrityKeyName,
      'channelIntegrityKeyVersion': ?channelIntegrityKeyVersion,
      'clientSecretStoreId': ?clientSecretStoreId,
      'clientSecretStoreUrl': ?clientSecretStoreUrl,
      'cloudWitnessContainerName': ?cloudWitnessContainerName,
      'cloudWitnessStorageAccountName': ?cloudWitnessStorageAccountName,
      'cloudWitnessStorageEndpoint': ?cloudWitnessStorageEndpoint,
      'clusterWitnessType': ?clusterWitnessType,
      'deviceSecrets': ?switch (deviceSecrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<SecretResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'encryptionKey': ?encryptionKey,
      'encryptionKeyThumbprint': ?encryptionKeyThumbprint,
      'fileShareWitnessLocation': ?fileShareWitnessLocation,
      'fileShareWitnessUsername': ?fileShareWitnessUsername,
      'id': ?id,
      'keyVaultSyncStatus': ?keyVaultSyncStatus,
      'name': ?name,
      'resourceKey': ?resourceKey,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelIntegrityKeyName: pulumi.decodeOptional(
        map['channelIntegrityKeyName'],
        pulumi.decodeString,
      ),
      channelIntegrityKeyVersion: pulumi.decodeOptional(
        map['channelIntegrityKeyVersion'],
        pulumi.decodeString,
      ),
      clientSecretStoreId: pulumi.decodeOptional(
        map['clientSecretStoreId'],
        pulumi.decodeString,
      ),
      clientSecretStoreUrl: pulumi.decodeOptional(
        map['clientSecretStoreUrl'],
        pulumi.decodeString,
      ),
      cloudWitnessContainerName: pulumi.decodeOptional(
        map['cloudWitnessContainerName'],
        pulumi.decodeString,
      ),
      cloudWitnessStorageAccountName: pulumi.decodeOptional(
        map['cloudWitnessStorageAccountName'],
        pulumi.decodeString,
      ),
      cloudWitnessStorageEndpoint: pulumi.decodeOptional(
        map['cloudWitnessStorageEndpoint'],
        pulumi.decodeString,
      ),
      clusterWitnessType: pulumi.decodeOptional(
        map['clusterWitnessType'],
        pulumi.decodeString,
      ),
      deviceSecrets: pulumi.decodeOptional(
        map['deviceSecrets'],
        (value) => pulumi.decodeObjectMap(value, SecretResponse.fromMap),
      ),
      encryptionKey: pulumi.decodeOptional(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      encryptionKeyThumbprint: pulumi.decodeOptional(
        map['encryptionKeyThumbprint'],
        pulumi.decodeString,
      ),
      fileShareWitnessLocation: pulumi.decodeOptional(
        map['fileShareWitnessLocation'],
        pulumi.decodeString,
      ),
      fileShareWitnessUsername: pulumi.decodeOptional(
        map['fileShareWitnessUsername'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultSyncStatus: pulumi.decodeOptional(
        map['keyVaultSyncStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceKey: pulumi.decodeOptional(
        map['resourceKey'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
