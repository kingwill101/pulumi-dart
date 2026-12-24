// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_flexible_server_high_availability.dart';
import 'get_flexible_server_maintenance_window.dart';
import 'get_flexible_server_storage.dart';

/// Result data returned by getFlexibleServer.
class const GetFlexibleServerResult({
  /// The Administrator login of the MySQL Flexible Server.
  final String? administratorLogin,

  /// The backup retention days of the MySQL Flexible Server.
  final int? backupRetentionDays,

  /// The ID of the virtual network subnet the MySQL Flexible Server is created in.
  final String? delegatedSubnetId,

  /// The fully qualified domain name of the MySQL Flexible Server.
  final String? fqdn,

  /// Is geo redundant backup enabled?
  final bool? geoRedundantBackupEnabled,

  /// A `highAvailability` block for this MySQL Flexible Server as defined below.
  final List<GetFlexibleServerHighAvailability>? highAvailabilities,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region of the MySQL Flexible Server.
  final String? location,

  /// A `maintenanceWindow` block for this MySQL Flexible Server as defined below.
  final List<GetFlexibleServerMaintenanceWindow>? maintenanceWindows,
  final String? name,

  /// The ID of the Private DNS zone of the MySQL Flexible Server.
  final String? privateDnsZoneId,

  /// Is the public network access enabled?
  final bool? publicNetworkAccessEnabled,

  /// The maximum number of replicas that a primary MySQL Flexible Server can have.
  final int? replicaCapacity,

  /// The replication role of the MySQL Flexible Server.
  final String? replicationRole,
  final String? resourceGroupName,
  final String? restorePointInTime,

  /// The SKU Name of the MySQL Flexible Server.
  final String? skuName,

  /// A `storage` block for this MySQL Flexible Server as defined below.
  final List<GetFlexibleServerStorage>? storages,

  /// A mapping of tags which are assigned to the MySQL Flexible Server.
  final Map<String, String>? tags,

  /// The version of the MySQL Flexible Server.
  final String? version,

  /// The Availability Zones where this MySQL Flexible Server is located.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'backupRetentionDays': ?backupRetentionDays,
      'delegatedSubnetId': ?delegatedSubnetId,
      'fqdn': ?fqdn,
      'geoRedundantBackupEnabled': ?geoRedundantBackupEnabled,
      'highAvailabilities': ?switch (highAvailabilities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFlexibleServerHighAvailability,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'maintenanceWindows': ?switch (maintenanceWindows) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFlexibleServerMaintenanceWindow,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'privateDnsZoneId': ?privateDnsZoneId,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'replicaCapacity': ?replicaCapacity,
      'replicationRole': ?replicationRole,
      'resourceGroupName': ?resourceGroupName,
      'restorePointInTime': ?restorePointInTime,
      'skuName': ?skuName,
      'storages': ?switch (storages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFlexibleServerStorage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tags': ?tags,
      'version': ?version,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      backupRetentionDays: pulumi.decodeOptional(
        map['backupRetentionDays'],
        pulumi.decodeInt,
      ),
      delegatedSubnetId: pulumi.decodeOptional(
        map['delegatedSubnetId'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      geoRedundantBackupEnabled: pulumi.decodeOptional(
        map['geoRedundantBackupEnabled'],
        pulumi.decodeBool,
      ),
      highAvailabilities: pulumi.decodeOptional(
        map['highAvailabilities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFlexibleServerHighAvailability.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceWindows: pulumi.decodeOptional(
        map['maintenanceWindows'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFlexibleServerMaintenanceWindow.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateDnsZoneId: pulumi.decodeOptional(
        map['privateDnsZoneId'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      replicaCapacity: pulumi.decodeOptional(
        map['replicaCapacity'],
        pulumi.decodeInt,
      ),
      replicationRole: pulumi.decodeOptional(
        map['replicationRole'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restorePointInTime: pulumi.decodeOptional(
        map['restorePointInTime'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      storages: pulumi.decodeOptional(
        map['storages'],
        (value) =>
            pulumi.decodeObjectList(value, GetFlexibleServerStorage.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
