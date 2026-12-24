// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_cluster_connection_string.dart';
import 'mongo_cluster_customer_managed_key.dart';
import 'mongo_cluster_identity.dart';
import 'mongo_cluster_restore.dart';

/// Input properties used for looking up and filtering MongoCluster resources.
class const MongoClusterState({
  /// The Password associated with the `administratorUsername` for the MongoDB Cluster.
  final pulumi.Input<String?>? administratorPassword,

  /// The administrator username of the MongoDB Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? administratorUsername,

  /// A list of allowed authentication modes for the MongoDB Cluster. Possible values are `NativeAuth` and `MicrosoftEntraID`.
  final pulumi.Input<List<String>?>? authenticationMethods,

  /// The compute tier to assign to the MongoDB Cluster. Possible values are `Free`, `M10`, `M20`, `M25`, `M30`, `M40`, `M50`, `M60`, `M80`, and `M200`.
  final pulumi.Input<String?>? computeTier,

  /// One or more `connectionStrings` blocks as defined below.
  final pulumi.Input<List<MongoClusterConnectionString>?>? connectionStrings,

  /// The creation mode for the MongoDB Cluster. Possible values are `Default`, `GeoReplica` and `PointInTimeRestore`. Defaults to `Default`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? createMode,

  /// A `customerManagedKey` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<MongoClusterCustomerManagedKey?>? customerManagedKey,

  /// Is the Data API for the MongoDB Cluster enabled? Defaults to `false`.
  ///
  /// &gt; **Note:** `dataApiModeEnabled` can only be set when `createMode` is `Default`. Once enabled, it can only be disabled by recreating the resource.
  final pulumi.Input<bool?>? dataApiModeEnabled,

  /// The high availability mode for the MongoDB Cluster. Possibles values are `Disabled` and `ZoneRedundantPreferred`.
  final pulumi.Input<String?>? highAvailabilityMode,

  /// An `identity` block as detailed below.
  ///
  /// &gt; **Note:** When adding or removing `identity`, a resource recreation will be triggered.
  final pulumi.Input<MongoClusterIdentity?>? identity,

  /// The supported Azure location where the MongoDB Cluster exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for the MongoDB Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The preview features that can be enabled on the MongoDB Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? previewFeatures,

  /// The Public Network Access setting for the MongoDB Cluster. Possibles values are `Disabled` and `Enabled`. Defaults to `Enabled`.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The name of the resource group in which to create the MongoDB Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `restore` block as defined below. Required when `createMode` is set to `PointInTimeRestore`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** When `PointInTimeRestore` is enabled, service API will also assign a value to `sourceServerId`. The user has to explicitly set this property in the Terraform configuration or handle it using `ignoreChanges`.
  final pulumi.Input<MongoClusterRestore?>? restore,

  /// The Number of shards to provision on the MongoDB Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? shardCount,

  /// The location of the source MongoDB Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceLocation,

  /// The ID of the replication source MongoDB Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? sourceServerId,

  /// The size of the data disk space for the MongoDB Cluster.
  final pulumi.Input<int?>? storageSizeInGb,

  /// The storage type for the MongoDB Cluster. Possible values are `PremiumSSD` and `PremiumSSDv2`. Defaults to `PremiumSSD`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? storageType,

  /// A mapping of tags to assign to the MongoDB Cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The version for the MongoDB Cluster. Possibles values are `5.0`, `6.0`, `7.0` and `8.0`.
  ///
  /// &gt; **Note:** `version` is required when `createMode` is `Default`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorPassword': ?administratorPassword,
      'administratorUsername': ?administratorUsername,
      'authenticationMethods': ?authenticationMethods,
      'computeTier': ?computeTier,
      'connectionStrings':
          ?pulumi.Input.mapOptionalInputValue<
            List<MongoClusterConnectionString>,
            List<Map<String, dynamic>>
          >(
            connectionStrings,
            (value) =>
                pulumi.Input.encodeList<
                  MongoClusterConnectionString,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createMode': ?createMode,
      'customerManagedKey':
          ?pulumi.Input.mapOptionalInputValue<
            MongoClusterCustomerManagedKey,
            Map<String, dynamic>
          >(customerManagedKey, (value) => value.toMap()),
      'dataApiModeEnabled': ?dataApiModeEnabled,
      'highAvailabilityMode': ?highAvailabilityMode,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            MongoClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'previewFeatures': ?previewFeatures,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': ?resourceGroupName,
      'restore':
          ?pulumi.Input.mapOptionalInputValue<
            MongoClusterRestore,
            Map<String, dynamic>
          >(restore, (value) => value.toMap()),
      'shardCount': ?shardCount,
      'sourceLocation': ?sourceLocation,
      'sourceServerId': ?sourceServerId,
      'storageSizeInGb': ?storageSizeInGb,
      'storageType': ?storageType,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorPassword: pulumi.decodeOptionalInput(
        map['administratorPassword'],
        pulumi.decodeString,
      ),
      administratorUsername: pulumi.decodeOptionalInput(
        map['administratorUsername'],
        pulumi.decodeString,
      ),
      authenticationMethods: pulumi.decodeOptionalInput(
        map['authenticationMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      computeTier: pulumi.decodeOptionalInput(
        map['computeTier'],
        pulumi.decodeString,
      ),
      connectionStrings: pulumi.decodeOptionalInput(
        map['connectionStrings'],
        (value) => pulumi.decodeObjectList(
          value,
          MongoClusterConnectionString.fromMap,
        ),
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        pulumi.decodeString,
      ),
      customerManagedKey: pulumi.decodeOptionalObjectInput(
        map['customerManagedKey'],
        MongoClusterCustomerManagedKey.fromMap,
      ),
      dataApiModeEnabled: pulumi.decodeOptionalInput(
        map['dataApiModeEnabled'],
        pulumi.decodeBool,
      ),
      highAvailabilityMode: pulumi.decodeOptionalInput(
        map['highAvailabilityMode'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        MongoClusterIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      previewFeatures: pulumi.decodeOptionalInput(
        map['previewFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restore: pulumi.decodeOptionalObjectInput(
        map['restore'],
        MongoClusterRestore.fromMap,
      ),
      shardCount: pulumi.decodeOptionalInput(
        map['shardCount'],
        pulumi.decodeInt,
      ),
      sourceLocation: pulumi.decodeOptionalInput(
        map['sourceLocation'],
        pulumi.decodeString,
      ),
      sourceServerId: pulumi.decodeOptionalInput(
        map['sourceServerId'],
        pulumi.decodeString,
      ),
      storageSizeInGb: pulumi.decodeOptionalInput(
        map['storageSizeInGb'],
        pulumi.decodeInt,
      ),
      storageType: pulumi.decodeOptionalInput(
        map['storageType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
