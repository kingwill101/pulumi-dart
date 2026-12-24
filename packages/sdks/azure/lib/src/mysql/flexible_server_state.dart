// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flexible_server_customer_managed_key.dart';
import 'flexible_server_high_availability.dart';
import 'flexible_server_identity.dart';
import 'flexible_server_maintenance_window.dart';
import 'flexible_server_storage.dart';

/// Input properties used for looking up and filtering FlexibleServer resources.
class const FlexibleServerState({
  /// The Administrator login for the MySQL Flexible Server. Required when `createMode` is `Default`. Changing this forces a new MySQL Flexible Server to be created.
  final pulumi.Input<String?>? administratorLogin,

  /// The Password associated with the `administratorLogin` for the MySQL Flexible Server.
  final pulumi.Input<String?>? administratorPassword,

  /// An integer value used to trigger an update for `administratorPasswordWo`. This property should be incremented when updating `administratorPasswordWo`.
  ///
  /// &gt; **Note:** Either `administratorPassword` or `administratorPasswordWo` is required when `createMode` is `Default`.
  final pulumi.Input<int?>? administratorPasswordWoVersion,

  /// The backup retention days for the MySQL Flexible Server. Possible values are between `1` and `35` days. Defaults to `7`.
  final pulumi.Input<int?>? backupRetentionDays,

  /// The creation mode which can be used to restore or replicate existing servers. Possible values are `Default`, `PointInTimeRestore`, `GeoRestore`, and `Replica`. Changing this forces a new MySQL Flexible Server to be created.
  ///
  /// &gt; **Note:** Creating a `GeoRestore` server requires the source server with `geoRedundantBackupEnabled` enabled.
  ///
  /// &gt; **Note:** When a server is first created it may not be immediately available for `geo restore` or `replica`. It may take a few minutes to several hours for the necessary metadata to be populated. Please see the [Geo Restore](https://learn.microsoft.com/azure/mysql/single-server/how-to-restore-server-portal#geo-restore) and the [Replica](https://learn.microsoft.com/azure/mysql/flexible-server/concepts-read-replicas#create-a-replica) for more information.
  ///
  /// &gt; **Note:** When importing a MySQL Flexible Server, `createMode` is not returned by the api so you will see a diff if `createMode` is specified in your config. To prevent recreation, use the `ignoreChanges` lifecycle meta-argument.
  final pulumi.Input<String?>? createMode,

  /// A `customerManagedKey` block as defined below.
  ///
  /// &gt; **Note:** `identity` is required when `customerManagedKey` is specified.
  final pulumi.Input<FlexibleServerCustomerManagedKey?>? customerManagedKey,

  /// The ID of the virtual network subnet to create the MySQL Flexible Server. Changing this forces a new MySQL Flexible Server to be created.
  final pulumi.Input<String?>? delegatedSubnetId,

  /// The fully qualified domain name of the MySQL Flexible Server.
  final pulumi.Input<String?>? fqdn,

  /// Should geo redundant backup enabled? Defaults to `false`. Changing this forces a new MySQL Flexible Server to be created.
  final pulumi.Input<bool?>? geoRedundantBackupEnabled,

  /// A `highAvailability` block as defined below.
  final pulumi.Input<FlexibleServerHighAvailability?>? highAvailability,

  /// An `identity` block as defined below.
  final pulumi.Input<FlexibleServerIdentity?>? identity,

  /// The Azure Region where the MySQL Flexible Server should exist. Changing this forces a new MySQL Flexible Server to be created.
  final pulumi.Input<String?>? location,

  /// A `maintenanceWindow` block as defined below.
  final pulumi.Input<FlexibleServerMaintenanceWindow?>? maintenanceWindow,

  /// The name which should be used for this MySQL Flexible Server. Changing this forces a new MySQL Flexible Server to be created.
  final pulumi.Input<String?>? name,

  /// The point in time to restore from `creationSourceServerId` when `createMode` is `PointInTimeRestore`. Changing this forces a new MySQL Flexible Server to be created.
  final pulumi.Input<String?>? pointInTimeRestoreTimeInUtc,

  /// The ID of the private DNS zone to create the MySQL Flexible Server. Changing this forces a new MySQL Flexible Server to be created.
  ///
  /// &gt; **Note:** The `privateDnsZoneId` is required when setting a `delegatedSubnetId`. The `azure.privatedns.Zone` should end with suffix `.mysql.database.azure.com`.
  final pulumi.Input<String?>? privateDnsZoneId,

  /// Whether approved public traffic is allowed through the firewall to this server. Possible values are `Enabled` and `Disabled`.
  ///
  /// &gt; **Note:** `publicNetworkAccess` is automatically set to `Disabled` if the server is created with VNet Integration (i.e. values are provided for `delegatedSubnetId` and `privateDnsZoneId`").
  final pulumi.Input<String?>? publicNetworkAccess,
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The maximum number of replicas that a primary MySQL Flexible Server can have.
  final pulumi.Input<int?>? replicaCapacity,

  /// The replication role. Possible value is `None`.
  ///
  /// &gt; **Note:** The `replicationRole` cannot be set while creating and only can be updated from `Replica` to `None`.
  final pulumi.Input<String?>? replicationRole,

  /// The name of the Resource Group where the MySQL Flexible Server should exist. Changing this forces a new MySQL Flexible Server to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The SKU Name for the MySQL Flexible Server.
  ///
  /// &gt; **Note:** `skuName` should start with SKU tier `B (Burstable)`, `GP (General Purpose)`, `MO (Memory Optimized)` like `B_Standard_B1ms`.
  final pulumi.Input<String?>? skuName,

  /// The resource ID of the source MySQL Flexible Server to be restored. Required when `createMode` is `PointInTimeRestore`, `GeoRestore`, and `Replica`. Changing this forces a new MySQL Flexible Server to be created.
  ///
  /// &gt; **Note:** The replica server is always created in the same resource group and subscription as the source server.
  final pulumi.Input<String?>? sourceServerId,

  /// A `storage` block as defined below.
  final pulumi.Input<FlexibleServerStorage?>? storage,

  /// A mapping of tags which should be assigned to the MySQL Flexible Server.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The version of the MySQL Flexible Server to use. Possible values are `5.7`, `8.0.21` and `8.4`.
  final pulumi.Input<String?>? version,

  /// Specifies the Availability Zone in which this MySQL Flexible Server should be located. Possible values are `1`, `2` and `3`.
  ///
  /// &gt; **Note:** Azure will automatically assign an Availability Zone if one is not specified. If the MySQL Flexible Server fails-over to the Standby Availability Zone, the `zone` will be updated to reflect the current Primary Availability Zone. You can use Terraform's `ignoreChanges` functionality to ignore changes to the `zone` and `high_availability[0].standby_availability_zone` fields should you wish for Terraform to not migrate the MySQL Flexible Server back to it's primary Availability Zone after a fail-over.
  ///
  /// &gt; **Note:** The Availability Zones available depend on the Azure Region that the MySQL Flexible Server is being deployed into - see [the Azure Availability Zones documentation](https://azure.microsoft.com/global-infrastructure/geographies/#geographies) for more information on which Availability Zones are available in each Azure Region.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'administratorPassword': ?administratorPassword,
      'administratorPasswordWoVersion': ?administratorPasswordWoVersion,
      'backupRetentionDays': ?backupRetentionDays,
      'createMode': ?createMode,
      'customerManagedKey':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleServerCustomerManagedKey,
            Map<String, dynamic>
          >(customerManagedKey, (value) => value.toMap()),
      'delegatedSubnetId': ?delegatedSubnetId,
      'fqdn': ?fqdn,
      'geoRedundantBackupEnabled': ?geoRedundantBackupEnabled,
      'highAvailability':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleServerHighAvailability,
            Map<String, dynamic>
          >(highAvailability, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleServerIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'maintenanceWindow':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleServerMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'name': ?name,
      'pointInTimeRestoreTimeInUtc': ?pointInTimeRestoreTimeInUtc,
      'privateDnsZoneId': ?privateDnsZoneId,
      'publicNetworkAccess': ?publicNetworkAccess,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'replicaCapacity': ?replicaCapacity,
      'replicationRole': ?replicationRole,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'sourceServerId': ?sourceServerId,
      'storage':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleServerStorage,
            Map<String, dynamic>
          >(storage, (value) => value.toMap()),
      'tags': ?tags,
      'version': ?version,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptionalInput(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      administratorPassword: pulumi.decodeOptionalInput(
        map['administratorPassword'],
        pulumi.decodeString,
      ),
      administratorPasswordWoVersion: pulumi.decodeOptionalInput(
        map['administratorPasswordWoVersion'],
        pulumi.decodeInt,
      ),
      backupRetentionDays: pulumi.decodeOptionalInput(
        map['backupRetentionDays'],
        pulumi.decodeInt,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        pulumi.decodeString,
      ),
      customerManagedKey: pulumi.decodeOptionalObjectInput(
        map['customerManagedKey'],
        FlexibleServerCustomerManagedKey.fromMap,
      ),
      delegatedSubnetId: pulumi.decodeOptionalInput(
        map['delegatedSubnetId'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      geoRedundantBackupEnabled: pulumi.decodeOptionalInput(
        map['geoRedundantBackupEnabled'],
        pulumi.decodeBool,
      ),
      highAvailability: pulumi.decodeOptionalObjectInput(
        map['highAvailability'],
        FlexibleServerHighAvailability.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        FlexibleServerIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeOptionalObjectInput(
        map['maintenanceWindow'],
        FlexibleServerMaintenanceWindow.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      pointInTimeRestoreTimeInUtc: pulumi.decodeOptionalInput(
        map['pointInTimeRestoreTimeInUtc'],
        pulumi.decodeString,
      ),
      privateDnsZoneId: pulumi.decodeOptionalInput(
        map['privateDnsZoneId'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      replicaCapacity: pulumi.decodeOptionalInput(
        map['replicaCapacity'],
        pulumi.decodeInt,
      ),
      replicationRole: pulumi.decodeOptionalInput(
        map['replicationRole'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptionalInput(map['skuName'], pulumi.decodeString),
      sourceServerId: pulumi.decodeOptionalInput(
        map['sourceServerId'],
        pulumi.decodeString,
      ),
      storage: pulumi.decodeOptionalObjectInput(
        map['storage'],
        FlexibleServerStorage.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
