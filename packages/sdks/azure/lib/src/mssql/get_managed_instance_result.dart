// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_instance_identity.dart';

/// Result data returned by getManagedInstance.
class const GetManagedInstanceResult({
  /// The administrator login name for the SQL Managed Instance.
  final String? administratorLogin,

  /// Specifies how the SQL Managed Instance will be collated.
  final String? collation,
  final String? customerManagedKeyId,

  /// The Dns Zone where the SQL Managed Instance is located.
  final String? dnsZone,

  /// The ID of the SQL Managed Instance which shares the DNS zone.
  final String? dnsZonePartnerId,

  /// The fully qualified domain name of the Azure Managed SQL Instance.
  final String? fqdn,

  /// Whether the SQL Managed Instance is using the Next-gen General Purpose service tier
  final bool? generalPurposeV2Enabled,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetManagedInstanceIdentity>? identities,

  /// What type of license the SQL Managed Instance uses.
  final String? licenseType,

  /// Specifies the supported Azure location where the resource exists.
  final String? location,

  /// The Minimum TLS Version.
  final String? minimumTlsVersion,
  final String? name,

  /// Specifies how the SQL Managed Instance will be accessed.
  final String? proxyOverride,

  /// Whether the public data endpoint is enabled.
  final bool? publicDataEndpointEnabled,
  final String? resourceGroupName,

  /// Specifies the SKU Name of the SQL Managed Instance.
  final String? skuName,

  /// Specifies the storage account type used to store backups for this database.
  final String? storageAccountType,

  /// Maximum storage space allocated for the SQL Managed Instance.
  final int? storageSizeInGb,

  /// The subnet resource ID that the SQL Managed Instance is associated with.
  final String? subnetId,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The TimeZone ID that the SQL Managed Instance is running in.
  final String? timezoneId,

  /// Number of cores that are assigned to the SQL Managed Instance.
  final int? vcores,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'collation': ?collation,
      'customerManagedKeyId': ?customerManagedKeyId,
      'dnsZone': ?dnsZone,
      'dnsZonePartnerId': ?dnsZonePartnerId,
      'fqdn': ?fqdn,
      'generalPurposeV2Enabled': ?generalPurposeV2Enabled,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetManagedInstanceIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'licenseType': ?licenseType,
      'location': ?location,
      'minimumTlsVersion': ?minimumTlsVersion,
      'name': ?name,
      'proxyOverride': ?proxyOverride,
      'publicDataEndpointEnabled': ?publicDataEndpointEnabled,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'storageAccountType': ?storageAccountType,
      'storageSizeInGb': ?storageSizeInGb,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'timezoneId': ?timezoneId,
      'vcores': ?vcores,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      collation: pulumi.decodeOptional(map['collation'], pulumi.decodeString),
      customerManagedKeyId: pulumi.decodeOptional(
        map['customerManagedKeyId'],
        pulumi.decodeString,
      ),
      dnsZone: pulumi.decodeOptional(map['dnsZone'], pulumi.decodeString),
      dnsZonePartnerId: pulumi.decodeOptional(
        map['dnsZonePartnerId'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      generalPurposeV2Enabled: pulumi.decodeOptional(
        map['generalPurposeV2Enabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) =>
            pulumi.decodeObjectList(value, GetManagedInstanceIdentity.fromMap),
      ),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      minimumTlsVersion: pulumi.decodeOptional(
        map['minimumTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      proxyOverride: pulumi.decodeOptional(
        map['proxyOverride'],
        pulumi.decodeString,
      ),
      publicDataEndpointEnabled: pulumi.decodeOptional(
        map['publicDataEndpointEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      storageAccountType: pulumi.decodeOptional(
        map['storageAccountType'],
        pulumi.decodeString,
      ),
      storageSizeInGb: pulumi.decodeOptional(
        map['storageSizeInGb'],
        pulumi.decodeInt,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timezoneId: pulumi.decodeOptional(map['timezoneId'], pulumi.decodeString),
      vcores: pulumi.decodeOptional(map['vcores'], pulumi.decodeInt),
    );
  }
}
