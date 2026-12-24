// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_credentials_response.dart';

class const AzureStorageSectionResponse({
  /// Storage Account Key (Deprecated).
  final pulumi.Input<String?>? accountKey,

  /// Storage Account Name.
  final pulumi.Input<String?>? accountName,

  /// Indicate if we are using Workspace ManagedIdentities/MSI token (Deprecated).
  final pulumi.Input<bool?>? areWorkspaceManagedIdentitiesAllowed,

  /// If this is an "DataStoreType.AzureBlob", the length of time (in seconds) to cache files locally after they are accessed (downloaded).
  final pulumi.Input<int?>? blobCacheTimeout,
  final pulumi.Input<ClientCredentialsResponse?>? clientCredentials,

  /// The storage container name.
  final pulumi.Input<String?>? containerName,

  /// The credential.
  final pulumi.Input<String?>? credential,

  /// The credential type.
  final pulumi.Input<String?>? credentialType,

  /// The host of the container.
  final pulumi.Input<String?>? endpoint,

  /// Indicate if we are using SAS token or Account Key (Deprecated).
  final pulumi.Input<bool?>? isSas,

  /// The protocol to use. Defaults to https.
  final pulumi.Input<String?>? protocol,

  /// Resource Group.
  final pulumi.Input<String?>? resourceGroup,

  /// SAS Token for the container (Deprecated).
  final pulumi.Input<String?>? sasToken,

  /// Indicates which identity to use to authenticate service data access to customer's storage.
  final pulumi.Input<String?>? serviceDataAccessAuthIdentity,

  /// Subscription ID.
  final pulumi.Input<String?>? subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountKey': ?accountKey,
      'accountName': ?accountName,
      'areWorkspaceManagedIdentitiesAllowed':
          ?areWorkspaceManagedIdentitiesAllowed,
      'blobCacheTimeout': ?blobCacheTimeout,
      'clientCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            ClientCredentialsResponse,
            Map<String, dynamic>
          >(clientCredentials, (value) => value.toMap()),
      'containerName': ?containerName,
      'credential': ?credential,
      'credentialType': ?credentialType,
      'endpoint': ?endpoint,
      'isSas': ?isSas,
      'protocol': ?protocol,
      'resourceGroup': ?resourceGroup,
      'sasToken': ?sasToken,
      'serviceDataAccessAuthIdentity': ?serviceDataAccessAuthIdentity,
      'subscriptionId': ?subscriptionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountKey: pulumi.decodeOptionalInput(
        map['accountKey'],
        pulumi.decodeString,
      ),
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      areWorkspaceManagedIdentitiesAllowed: pulumi.decodeOptionalInput(
        map['areWorkspaceManagedIdentitiesAllowed'],
        pulumi.decodeBool,
      ),
      blobCacheTimeout: pulumi.decodeOptionalInput(
        map['blobCacheTimeout'],
        pulumi.decodeInt,
      ),
      clientCredentials: pulumi.decodeOptionalObjectInput(
        map['clientCredentials'],
        ClientCredentialsResponse.fromMap,
      ),
      containerName: pulumi.decodeOptionalInput(
        map['containerName'],
        pulumi.decodeString,
      ),
      credential: pulumi.decodeOptionalInput(
        map['credential'],
        pulumi.decodeString,
      ),
      credentialType: pulumi.decodeOptionalInput(
        map['credentialType'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      isSas: pulumi.decodeOptionalInput(map['isSas'], pulumi.decodeBool),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      resourceGroup: pulumi.decodeOptionalInput(
        map['resourceGroup'],
        pulumi.decodeString,
      ),
      sasToken: pulumi.decodeOptionalInput(
        map['sasToken'],
        pulumi.decodeString,
      ),
      serviceDataAccessAuthIdentity: pulumi.decodeOptionalInput(
        map['serviceDataAccessAuthIdentity'],
        pulumi.decodeString,
      ),
      subscriptionId: pulumi.decodeOptionalInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
