// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_flexible_server_high_availability.dart';

/// Result data returned by getFlexibleServer.
class const GetFlexibleServerResult({
  /// The Administrator login for the PostgreSQL Flexible Server.
  final String? administratorLogin,

  /// Is the storage auto grow for PostgreSQL Flexible Server enabled?
  final bool? autoGrowEnabled,

  /// The backup retention days for the PostgreSQL Flexible Server.
  final int? backupRetentionDays,

  /// The ID of the virtual network subnet to create the PostgreSQL Flexible Server.
  final String? delegatedSubnetId,

  /// The FQDN of the PostgreSQL Flexible Server.
  final String? fqdn,

  /// A `highAvailability` block for this PostgreSQL Flexible Server as defined below.
  final List<GetFlexibleServerHighAvailability>? highAvailabilities,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Azure Region where the PostgreSQL Flexible Server exists.
  final String? location,
  final String? name,

  /// Is public network access enabled?
  final bool? publicNetworkAccessEnabled,
  final String? resourceGroupName,

  /// The SKU Name for the PostgreSQL Flexible Server. The name of the SKU, follows the `tier` + `name` pattern (e.g. `B_Standard_B1ms`, `GP_Standard_D2s_v3`, `MO_Standard_E4s_v3`).
  final String? skuName,

  /// The max storage allowed for the PostgreSQL Flexible Server.
  final int? storageMb,

  /// A mapping of tags assigned to the PostgreSQL Flexible Server.
  final Map<String, String>? tags,

  /// The version of PostgreSQL Flexible Server to use.
  final String? version,

  /// The Availability Zones where this PostgreSQL Flexible Server is located.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'autoGrowEnabled': ?autoGrowEnabled,
      'backupRetentionDays': ?backupRetentionDays,
      'delegatedSubnetId': ?delegatedSubnetId,
      'fqdn': ?fqdn,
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
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'storageMb': ?storageMb,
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
      autoGrowEnabled: pulumi.decodeOptional(
        map['autoGrowEnabled'],
        pulumi.decodeBool,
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
      highAvailabilities: pulumi.decodeOptional(
        map['highAvailabilities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFlexibleServerHighAvailability.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      storageMb: pulumi.decodeOptional(map['storageMb'], pulumi.decodeInt),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
