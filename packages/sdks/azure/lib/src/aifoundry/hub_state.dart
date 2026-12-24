// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hub_encryption.dart';
import 'hub_identity.dart';
import 'hub_managed_network.dart';

/// Input properties used for looking up and filtering Hub resources.
class const HubState({
  /// The Application Insights ID that should be used by this AI Foundry Hub.
  final pulumi.Input<String?>? applicationInsightsId,

  /// The Container Registry ID that should be used by this AI Foundry Hub.
  final pulumi.Input<String?>? containerRegistryId,

  /// The description of this AI Foundry Hub.
  final pulumi.Input<String?>? description,

  /// The URL for the discovery service to identify regional endpoints for AI Foundry Hub services.
  final pulumi.Input<String?>? discoveryUrl,

  /// An `encryption` block as defined below. Changing this forces a new AI Foundry Hub to be created.
  final pulumi.Input<HubEncryption?>? encryption,

  /// The display name of this AI Foundry Hub.
  final pulumi.Input<String?>? friendlyName,

  /// Whether High Business Impact (HBI) should be enabled or not. Enabling this setting will reduce diagnostic data collected by the service. Changing this forces a new AI Foundry Hub to be created. Defaults to `false`.
  ///
  /// &gt; **Note:** `highBusinessImpactEnabled` will be enabled by default when creating an AI Foundry Hub with `encryption` enabled.
  final pulumi.Input<bool?>? highBusinessImpactEnabled,

  /// A `identity` block as defined below.
  final pulumi.Input<HubIdentity?>? identity,

  /// The Key Vault ID that should be used by this AI Foundry Hub. Changing this forces a new AI Foundry Hub to be created.
  final pulumi.Input<String?>? keyVaultId,

  /// The Azure Region where the AI Foundry Hub should exist. Changing this forces a new AI Foundry Hub to be created.
  final pulumi.Input<String?>? location,

  /// A `managedNetwork` block as defined below.
  final pulumi.Input<HubManagedNetwork?>? managedNetwork,

  /// The name which should be used for this AI Foundry Hub. Changing this forces a new AI Foundry Hub to be created.
  final pulumi.Input<String?>? name,

  /// The user assigned identity ID that represents the AI Foundry Hub identity. This must be set when enabling encryption with a user assigned identity.
  final pulumi.Input<String?>? primaryUserAssignedIdentity,

  /// Whether public network access for this AI Service Hub should be enabled. Possible values include `Enabled` and `Disabled`. Defaults to `Enabled`.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The name of the Resource Group where the AI Foundry Hub should exist. Changing this forces a new AI Foundry Hub to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The Storage Account ID that should be used by this AI Foundry Hub. Changing this forces a new AI Foundry Hub to be created.
  final pulumi.Input<String?>? storageAccountId,

  /// A mapping of tags which should be assigned to the AI Foundry Hub.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The immutable ID associated with this AI Foundry Hub.
  final pulumi.Input<String?>? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationInsightsId': ?applicationInsightsId,
      'containerRegistryId': ?containerRegistryId,
      'description': ?description,
      'discoveryUrl': ?discoveryUrl,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            HubEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'friendlyName': ?friendlyName,
      'highBusinessImpactEnabled': ?highBusinessImpactEnabled,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            HubIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'keyVaultId': ?keyVaultId,
      'location': ?location,
      'managedNetwork':
          ?pulumi.Input.mapOptionalInputValue<
            HubManagedNetwork,
            Map<String, dynamic>
          >(managedNetwork, (value) => value.toMap()),
      'name': ?name,
      'primaryUserAssignedIdentity': ?primaryUserAssignedIdentity,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': ?resourceGroupName,
      'storageAccountId': ?storageAccountId,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationInsightsId: pulumi.decodeOptionalInput(
        map['applicationInsightsId'],
        pulumi.decodeString,
      ),
      containerRegistryId: pulumi.decodeOptionalInput(
        map['containerRegistryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      discoveryUrl: pulumi.decodeOptionalInput(
        map['discoveryUrl'],
        pulumi.decodeString,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        HubEncryption.fromMap,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      highBusinessImpactEnabled: pulumi.decodeOptionalInput(
        map['highBusinessImpactEnabled'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        HubIdentity.fromMap,
      ),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedNetwork: pulumi.decodeOptionalObjectInput(
        map['managedNetwork'],
        HubManagedNetwork.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      primaryUserAssignedIdentity: pulumi.decodeOptionalInput(
        map['primaryUserAssignedIdentity'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptionalInput(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
