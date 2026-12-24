// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_sku.dart';
import 'identity.dart';
import 'ingestion_storage.dart';

/// {@template pulumi_purview_account_args_doc}
/// The set of arguments for Account.
/// {@endtemplate}
/// {@macro pulumi_purview_account_args_doc}
class AccountArgs {
  /// The name of the account.
  final pulumi.Input<String?>? accountName;

  /// The Managed Identity of the resource
  final pulumi.Input<Identity?>? identity;

  /// Ingestion Storage Account Info
  final pulumi.Input<IngestionStorage?>? ingestionStorage;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Gets or sets the state of managed eventhub. If enabled managed eventhub will be created, if disabled the managed eventhub will be removed.
  final pulumi.Input<dynamic>? managedEventHubState;

  /// Gets or sets the managed resource group name
  final pulumi.Input<String?>? managedResourceGroupName;

  /// Gets or sets the public network access for managed resources.
  final pulumi.Input<dynamic>? managedResourcesPublicNetworkAccess;

  /// Gets or sets the public network access.
  final pulumi.Input<dynamic>? publicNetworkAccess;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Gets or sets the Sku.
  final pulumi.Input<AccountSku?>? sku;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Gets or sets the state of tenant endpoint.
  final pulumi.Input<dynamic>? tenantEndpointState;

  /// Creates a new [AccountArgs].
  /// [accountName] The name of the account.
  /// [identity] The Managed Identity of the resource
  /// [ingestionStorage] Ingestion Storage Account Info
  /// [location] The geo-location where the resource lives
  /// [managedEventHubState] Gets or sets the state of managed eventhub. If enabled managed eventhub will be created, if disabled the managed eventhub will be removed.
  /// [managedResourceGroupName] Gets or sets the managed resource group name
  /// [managedResourcesPublicNetworkAccess] Gets or sets the public network access for managed resources.
  /// [publicNetworkAccess] Gets or sets the public network access.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [sku] Gets or sets the Sku.
  /// [tags] Resource tags.
  /// [tenantEndpointState] Gets or sets the state of tenant endpoint.
  new({
    this.accountName,
    this.identity,
    this.ingestionStorage,
    this.location,
    pulumi.Input<dynamic>? managedEventHubState,
    this.managedResourceGroupName,
    pulumi.Input<dynamic>? managedResourcesPublicNetworkAccess,
    pulumi.Input<dynamic>? publicNetworkAccess,
    required this.resourceGroupName,
    this.sku,
    this.tags,
    this.tenantEndpointState,
  }) : managedEventHubState =
           managedEventHubState ?? pulumi.Input.fromValue('NotSpecified'),
       managedResourcesPublicNetworkAccess =
           managedResourcesPublicNetworkAccess ??
           pulumi.Input.fromValue('NotSpecified'),
       publicNetworkAccess =
           publicNetworkAccess ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': ?accountName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'ingestionStorage':
          ?pulumi.Input.mapOptionalInputValue<
            IngestionStorage,
            Map<String, dynamic>
          >(ingestionStorage, (value) => value.toMap()),
      'location': ?location,
      'managedEventHubState': ?managedEventHubState,
      'managedResourceGroupName': ?managedResourceGroupName,
      'managedResourcesPublicNetworkAccess':
          ?managedResourcesPublicNetworkAccess,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<AccountSku, Map<String, dynamic>>(
            sku,
            (value) => value.toMap(),
          ),
      'tags': ?tags,
      'tenantEndpointState': ?tenantEndpointState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeOptionalInput(
        map['accountName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      ingestionStorage: pulumi.decodeOptionalObjectInput(
        map['ingestionStorage'],
        IngestionStorage.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedEventHubState: pulumi.decodeOptionalInput(
        map['managedEventHubState'],
        (value) => value,
      ),
      managedResourceGroupName: pulumi.decodeOptionalInput(
        map['managedResourceGroupName'],
        pulumi.decodeString,
      ),
      managedResourcesPublicNetworkAccess: pulumi.decodeOptionalInput(
        map['managedResourcesPublicNetworkAccess'],
        (value) => value,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], AccountSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantEndpointState: pulumi.decodeOptionalInput(
        map['tenantEndpointState'],
        (value) => value,
      ),
    );
  }
}
