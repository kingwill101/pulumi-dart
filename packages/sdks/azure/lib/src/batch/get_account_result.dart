// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_encryption.dart';
import 'get_account_key_vault_reference.dart';

/// Result data returned by getAccount.
class const GetAccountResult({
  /// The account endpoint used to interact with the Batch service.
  final String? accountEndpoint,

  /// The `encryption` block that describes the Azure KeyVault key reference used to encrypt data for the Azure Batch account.
  final List<GetAccountEncryption>? encryptions,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The `keyVaultReference` block that describes the Azure KeyVault reference to use when deploying the Azure Batch account using the `UserSubscription` pool allocation mode.
  final List<GetAccountKeyVaultReference>? keyVaultReferences,

  /// The Azure Region in which this Batch account exists.
  final String? location,

  /// The Batch account name.
  final String? name,

  /// The pool allocation mode configured for this Batch account.
  final String? poolAllocationMode,

  /// The Batch account primary access key.
  final String? primaryAccessKey,
  final String? resourceGroupName,

  /// The Batch account secondary access key.
  final String? secondaryAccessKey,

  /// The ID of the Storage Account used for this Batch account.
  final String? storageAccountId,

  /// A map of tags assigned to the Batch account.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountEndpoint': ?accountEndpoint,
      'encryptions': ?switch (encryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountEncryption, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'keyVaultReferences': ?switch (keyVaultReferences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountKeyVaultReference,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'poolAllocationMode': ?poolAllocationMode,
      'primaryAccessKey': ?primaryAccessKey,
      'resourceGroupName': ?resourceGroupName,
      'secondaryAccessKey': ?secondaryAccessKey,
      'storageAccountId': ?storageAccountId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountEndpoint: pulumi.decodeOptional(
        map['accountEndpoint'],
        pulumi.decodeString,
      ),
      encryptions: pulumi.decodeOptional(
        map['encryptions'],
        (value) => pulumi.decodeObjectList(value, GetAccountEncryption.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultReferences: pulumi.decodeOptional(
        map['keyVaultReferences'],
        (value) =>
            pulumi.decodeObjectList(value, GetAccountKeyVaultReference.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      poolAllocationMode: pulumi.decodeOptional(
        map['poolAllocationMode'],
        pulumi.decodeString,
      ),
      primaryAccessKey: pulumi.decodeOptional(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptional(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
