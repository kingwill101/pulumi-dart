// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_identity.dart';
import 'account_managed_resource.dart';

/// Input properties used for looking up and filtering Account resources.
class const AccountState({
  /// Atlas Kafka endpoint primary connection string.
  final pulumi.Input<String?>? atlasKafkaEndpointPrimaryConnectionString,

  /// Atlas Kafka endpoint secondary connection string.
  final pulumi.Input<String?>? atlasKafkaEndpointSecondaryConnectionString,

  /// Configured in AWS to allow use of the role arn used for scanning
  final pulumi.Input<String?>? awsExternalId,

  /// Catalog endpoint.
  final pulumi.Input<String?>? catalogEndpoint,

  /// Guardian endpoint.
  final pulumi.Input<String?>? guardianEndpoint,

  /// An `identity` block as defined below.
  final pulumi.Input<AccountIdentity?>? identity,

  /// The Azure Region where the Purview Account should exist. Changing this forces a new Purview Account to be created.
  final pulumi.Input<String?>? location,

  /// Whether the Purview Account should create a managed Event Hub Namespace. Defaults to `true`.
  ///
  /// &gt; **Note:** `managedEventHubEnabled` must be `false` in order to use a Kafka Configuration with the Purview Account.
  final pulumi.Input<bool?>? managedEventHubEnabled,

  /// The name which should be used for the new Resource Group where Purview Account creates the managed resources. Changing this forces a new Purview Account to be created.
  ///
  /// &gt; **Note:** `managedResourceGroupName` must be a new Resource Group.
  final pulumi.Input<String?>? managedResourceGroupName,

  /// A `managedResources` block as defined below.
  final pulumi.Input<List<AccountManagedResource>?>? managedResources,

  /// The name which should be used for this Purview Account. Changing this forces a new Purview Account to be created.
  final pulumi.Input<String?>? name,

  /// Should the Purview Account be visible to the public network? Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkEnabled,

  /// The name of the Resource Group where the Purview Account should exist. Changing this forces a new Purview Account to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// Scan endpoint.
  final pulumi.Input<String?>? scanEndpoint,

  /// A mapping of tags which should be assigned to the Purview Account.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'atlasKafkaEndpointPrimaryConnectionString':
          ?atlasKafkaEndpointPrimaryConnectionString,
      'atlasKafkaEndpointSecondaryConnectionString':
          ?atlasKafkaEndpointSecondaryConnectionString,
      'awsExternalId': ?awsExternalId,
      'catalogEndpoint': ?catalogEndpoint,
      'guardianEndpoint': ?guardianEndpoint,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AccountIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'managedEventHubEnabled': ?managedEventHubEnabled,
      'managedResourceGroupName': ?managedResourceGroupName,
      'managedResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<AccountManagedResource>,
            List<Map<String, dynamic>>
          >(
            managedResources,
            (value) =>
                pulumi.Input.encodeList<
                  AccountManagedResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'publicNetworkEnabled': ?publicNetworkEnabled,
      'resourceGroupName': ?resourceGroupName,
      'scanEndpoint': ?scanEndpoint,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      atlasKafkaEndpointPrimaryConnectionString: pulumi.decodeOptionalInput(
        map['atlasKafkaEndpointPrimaryConnectionString'],
        pulumi.decodeString,
      ),
      atlasKafkaEndpointSecondaryConnectionString: pulumi.decodeOptionalInput(
        map['atlasKafkaEndpointSecondaryConnectionString'],
        pulumi.decodeString,
      ),
      awsExternalId: pulumi.decodeOptionalInput(
        map['awsExternalId'],
        pulumi.decodeString,
      ),
      catalogEndpoint: pulumi.decodeOptionalInput(
        map['catalogEndpoint'],
        pulumi.decodeString,
      ),
      guardianEndpoint: pulumi.decodeOptionalInput(
        map['guardianEndpoint'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AccountIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedEventHubEnabled: pulumi.decodeOptionalInput(
        map['managedEventHubEnabled'],
        pulumi.decodeBool,
      ),
      managedResourceGroupName: pulumi.decodeOptionalInput(
        map['managedResourceGroupName'],
        pulumi.decodeString,
      ),
      managedResources: pulumi.decodeOptionalInput(
        map['managedResources'],
        (value) =>
            pulumi.decodeObjectList(value, AccountManagedResource.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scanEndpoint: pulumi.decodeOptionalInput(
        map['scanEndpoint'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
