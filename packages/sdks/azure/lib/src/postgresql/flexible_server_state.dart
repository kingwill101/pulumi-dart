// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flexible_server_authentication.dart';
import 'flexible_server_cluster.dart';
import 'flexible_server_customer_managed_key.dart';
import 'flexible_server_high_availability.dart';
import 'flexible_server_identity.dart';
import 'flexible_server_maintenance_window.dart';

/// Input properties used for looking up and filtering FlexibleServer resources.
class const FlexibleServerState({
  /// The Administrator login for the PostgreSQL Flexible Server. Required when `createMode` is `Default` and `authentication.password_auth_enabled` is `true`.
  ///
  /// &gt; **Note:** Once `administratorLogin` is specified, changing this forces a new PostgreSQL Flexible Server to be created.
  ///
  /// &gt; **Note:** To create with `administratorLogin` specified or update with it first specified , `authentication.password_auth_enabled` must be set to `true`.
  final pulumi.Input<String?>? administratorLogin,

  /// The Password associated with the `administratorLogin` for the PostgreSQL Flexible Server.
  final pulumi.Input<String?>? administratorPassword,

  /// An integer value used to trigger an update for `administratorPasswordWo`. This property should be incremented when updating `administratorPasswordWo`.
  final pulumi.Input<int?>? administratorPasswordWoVersion,

  /// An `authentication` block as defined below.
  final pulumi.Input<FlexibleServerAuthentication?>? authentication,

  /// Is the storage auto grow for PostgreSQL Flexible Server enabled? Defaults to `false`.
  final pulumi.Input<bool?>? autoGrowEnabled,

  /// The backup retention days for the PostgreSQL Flexible Server. Possible values are between `7` and `35` days.
  final pulumi.Input<int?>? backupRetentionDays,

  /// A `cluster` block as defined below.
  final pulumi.Input<FlexibleServerCluster?>? cluster,

  /// The creation mode which can be used to restore or replicate existing servers. Possible values are `Default`, `GeoRestore`, `PointInTimeRestore`, `Replica`, `ReviveDropped` and `Update`.
  final pulumi.Input<String?>? createMode,

  /// A `customerManagedKey` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<FlexibleServerCustomerManagedKey?>? customerManagedKey,

  /// The ID of the virtual network subnet to create the PostgreSQL Flexible Server. The provided subnet should not have any other resource deployed in it and this subnet will be delegated to the PostgreSQL Flexible Server, if not already delegated. Changing this forces a new PostgreSQL Flexible Server to be created.
  final pulumi.Input<String?>? delegatedSubnetId,

  /// The FQDN of the PostgreSQL Flexible Server.
  final pulumi.Input<String?>? fqdn,

  /// Is Geo-Redundant backup enabled on the PostgreSQL Flexible Server. Defaults to `false`. Changing this forces a new PostgreSQL Flexible Server to be created.
  final pulumi.Input<bool?>? geoRedundantBackupEnabled,

  /// A `highAvailability` block as defined below.
  final pulumi.Input<FlexibleServerHighAvailability?>? highAvailability,

  /// An `identity` block as defined below.
  final pulumi.Input<FlexibleServerIdentity?>? identity,

  /// The Azure Region where the PostgreSQL Flexible Server should exist. Changing this forces a new PostgreSQL Flexible Server to be created.
  final pulumi.Input<String?>? location,

  /// A `maintenanceWindow` block as defined below.
  final pulumi.Input<FlexibleServerMaintenanceWindow?>? maintenanceWindow,

  /// The name which should be used for this PostgreSQL Flexible Server. Changing this forces a new PostgreSQL Flexible Server to be created.
  ///
  /// &gt; **Note:** This must be unique across the entire Azure service, not just within the resource group.
  final pulumi.Input<String?>? name,

  /// The point in time to restore from `sourceServerId` when `createMode` is `GeoRestore`, `PointInTimeRestore`. Changing this forces a new PostgreSQL Flexible Server to be created.
  final pulumi.Input<String?>? pointInTimeRestoreTimeInUtc,

  /// The ID of the private DNS zone to create the PostgreSQL Flexible Server.
  ///
  /// &gt; **Note:** There will be a breaking change from upstream service at 15th July 2021, the `privateDnsZoneId` will be required when setting a `delegatedSubnetId`. For existing flexible servers who don't want to be recreated, you need to provide the `privateDnsZoneId` to the service team to manually migrate to the specified private DNS zone. The `azure.privatedns.Zone` should end with suffix `.postgres.database.azure.com`.
  final pulumi.Input<String?>? privateDnsZoneId,

  /// Specifies whether this PostgreSQL Flexible Server is publicly accessible. Defaults to `true`.
  ///
  /// &gt; **Note:** `publicNetworkAccessEnabled` must be set to `false` when `delegatedSubnetId` and `privateDnsZoneId` have a value.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The replication role for the PostgreSQL Flexible Server. Possible value is `None`.
  ///
  /// &gt; **Note:** The `replicationRole` cannot be set while creating and only can be updated to `None` for replica server.
  final pulumi.Input<String?>? replicationRole,

  /// The name of the Resource Group where the PostgreSQL Flexible Server should exist. Changing this forces a new PostgreSQL Flexible Server to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// The SKU Name for the PostgreSQL Flexible Server. The name of the SKU, follows the `tier` + `name` pattern (e.g. `B_Standard_B1ms`, `GP_Standard_D2s_v3`, `MO_Standard_E4s_v3`).
  final pulumi.Input<String?>? skuName,

  /// The resource ID of the source PostgreSQL Flexible Server to be restored. Required when `createMode` is `GeoRestore`, `PointInTimeRestore` or `Replica`. Changing this forces a new PostgreSQL Flexible Server to be created.
  final pulumi.Input<String?>? sourceServerId,

  /// The max storage allowed for the PostgreSQL Flexible Server. Possible values are `32768`, `65536`, `131072`, `262144`, `524288`, `1048576`, `2097152`, `4193280`, `4194304`, `8388608`, `16777216` and `33553408`.
  ///
  /// &gt; **Note:** If the `storageMb` field is undefined on the initial deployment of the PostgreSQL Flexible Server resource it will default to `32768`. If the `storageMb` field has been defined and then removed, the `storageMb` field will retain the previously defined value.
  ///
  /// &gt; **Note:** The `storageMb` can only be scaled up, for example, you can scale the `storageMb` from `32768` to `65536`, but not from `65536` to `32768`. Scaling down `storageMb` forces a new PostgreSQL Flexible Server to be created.
  final pulumi.Input<int?>? storageMb,

  /// The name of storage performance tier for IOPS of the PostgreSQL Flexible Server. Possible values are `P4`, `P6`, `P10`, `P15`,`P20`, `P30`,`P40`, `P50`,`P60`, `P70` or `P80`. Default value is dependent on the `storageMb` value. Please see the `storageTier` defaults based on `storageMb` table below.
  ///
  /// &gt; **Note:** The `storageTier` can be scaled once every 12 hours, this restriction is in place to ensure stability and performance after any changes to your PostgreSQL Flexible Server's configuration.
  final pulumi.Input<String?>? storageTier,

  /// A mapping of tags which should be assigned to the PostgreSQL Flexible Server.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The version of PostgreSQL Flexible Server to use. Possible values are `11`,`12`, `13`, `14`, `15`, `16`, `17`, and `18`. Required when `createMode` is `Default`.
  ///
  /// &gt; **Note:** Downgrading `version` isn't supported and will force a new PostgreSQL Flexible Server to be created.
  ///
  /// &gt; **Note:** In-place version updates are irreversible and may cause downtime for the PostgreSQL Flexible Server, determined by the size of the instance.
  ///
  /// &gt; **Note:** Major version upgrades are not supported when `cluster` is specified.
  ///
  /// &gt; **Note:** Versions 11, 12, 13 are in Extended Support. Upgrade to a supported version before August 1, 2026 to avoid Extended Support billing. see [Eligible PostgreSQL versions](https://learn.microsoft.com/en-us/azure/postgresql/configure-maintain/extended-support#eligible-postgresql-versions)
  final pulumi.Input<String?>? version,

  /// Specifies the Availability Zone in which the PostgreSQL Flexible Server should be located.
  ///
  /// &gt; **Note:** Azure will automatically assign an Availability Zone if one is not specified. If the PostgreSQL Flexible Server fails-over to the Standby Availability Zone, the `zone` will be updated to reflect the current Primary Availability Zone. You can use Terraform's `ignoreChanges` functionality to ignore changes to the `zone` and `high_availability[0].standby_availability_zone` fields should you wish for Terraform to not migrate the PostgreSQL Flexible Server back to it's primary Availability Zone after a fail-over.
  ///
  /// &gt; **Note:** The Availability Zones available depend on the Azure Region that the PostgreSQL Flexible Server is being deployed into - see [the Azure Availability Zones documentation](https://azure.microsoft.com/global-infrastructure/geographies/#geographies) for more information on which Availability Zones are available in each Azure Region.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'administratorPassword': ?administratorPassword,
      'administratorPasswordWoVersion': ?administratorPasswordWoVersion,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleServerAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'autoGrowEnabled': ?autoGrowEnabled,
      'backupRetentionDays': ?backupRetentionDays,
      'cluster':
          ?pulumi.Input.mapOptionalInputValue<
            FlexibleServerCluster,
            Map<String, dynamic>
          >(cluster, (value) => value.toMap()),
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
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'replicationRole': ?replicationRole,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'sourceServerId': ?sourceServerId,
      'storageMb': ?storageMb,
      'storageTier': ?storageTier,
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
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FlexibleServerAuthentication.fromMap,
      ),
      autoGrowEnabled: pulumi.decodeOptionalInput(
        map['autoGrowEnabled'],
        pulumi.decodeBool,
      ),
      backupRetentionDays: pulumi.decodeOptionalInput(
        map['backupRetentionDays'],
        pulumi.decodeInt,
      ),
      cluster: pulumi.decodeOptionalObjectInput(
        map['cluster'],
        FlexibleServerCluster.fromMap,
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
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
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
      storageMb: pulumi.decodeOptionalInput(map['storageMb'], pulumi.decodeInt),
      storageTier: pulumi.decodeOptionalInput(
        map['storageTier'],
        pulumi.decodeString,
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
