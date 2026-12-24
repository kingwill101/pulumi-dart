// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration settings of the storage of the tokens if blob storage is used.
class const BlobStorageTokenStoreResponse({
  /// The URI of the blob storage containing the tokens. Should not be used along with sasUrlSettingName.
  final pulumi.Input<String?>? blobContainerUri,

  /// The Client ID of a User-Assigned Managed Identity. Should not be used along with managedIdentityResourceId.
  final pulumi.Input<String?>? clientId,

  /// The Resource ID of a User-Assigned Managed Identity. Should not be used along with clientId.
  final pulumi.Input<String?>? managedIdentityResourceId,

  /// The name of the app secrets containing the SAS URL of the blob storage containing the tokens. Should not be used along with blobContainerUri.
  final pulumi.Input<String?>? sasUrlSettingName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobContainerUri': ?blobContainerUri,
      'clientId': ?clientId,
      'managedIdentityResourceId': ?managedIdentityResourceId,
      'sasUrlSettingName': ?sasUrlSettingName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobContainerUri: pulumi.decodeOptionalInput(
        map['blobContainerUri'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      managedIdentityResourceId: pulumi.decodeOptionalInput(
        map['managedIdentityResourceId'],
        pulumi.decodeString,
      ),
      sasUrlSettingName: pulumi.decodeOptionalInput(
        map['sasUrlSettingName'],
        pulumi.decodeString,
      ),
    );
  }
}
