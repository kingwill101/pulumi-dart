// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_instance_external_administrator_response.dart';
import 'managed_instance_pec_property_response.dart';
import 'resource_identity_response.dart';
import 'service_principal_response.dart';
import 'sku_response.dart';

/// Result data returned by getManagedInstance.
class const GetManagedInstanceResult({
  /// Administrator username for the managed instance. Can only be specified when the managed instance is being created (and is required for creation).
  final String? administratorLogin,

  /// The Azure Active Directory administrator of the instance. This can only be used at instance create time. If used for instance update, it will be ignored or it will result in an error. For updates individual APIs will need to be used.
  final ManagedInstanceExternalAdministratorResponse? administrators,

  /// The managed instance's authentication metadata lookup mode.
  final String? authenticationMetadata,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Collation of the managed instance.
  final String? collation,

  /// Specifies the point in time (ISO8601 format) of the Managed Instance creation.
  final String? createTime,

  /// The storage account type used to store backups for this instance. The options are Local (LocallyRedundantStorage), Zone (ZoneRedundantStorage), Geo (GeoRedundantStorage) and GeoZone(GeoZoneRedundantStorage)
  final String? currentBackupStorageRedundancy,

  /// Specifies the internal format of instance databases specific to the SQL engine version.
  final String? databaseFormat,

  /// The Dns Zone that the managed instance is in.
  final String? dnsZone,

  /// Status of external governance.
  final String? externalGovernanceStatus,

  /// The fully qualified domain name of the managed instance.
  final String? fullyQualifiedDomainName,

  /// Hybrid secondary usage. Possible values are 'Active' (default value) and 'Passive' (customer uses the secondary as Passive DR).
  final String? hybridSecondaryUsage,

  /// Hybrid secondary usage detected. Possible values are 'Active' (customer does not meet the requirements to use the secondary as Passive DR) and 'Passive' (customer meets the requirements to use the secondary as Passive DR).
  final String? hybridSecondaryUsageDetected,

  /// Resource ID.
  final String? id,

  /// The Azure Active Directory identity of the managed instance.
  final ResourceIdentityResponse? identity,

  /// The Id of the instance pool this managed server belongs to.
  final String? instancePoolId,

  /// Whether or not this is a GPv2 variant of General Purpose edition.
  final bool? isGeneralPurposeV2,

  /// A CMK URI of the key to use for encryption.
  final String? keyId,

  /// The license type. Possible values are 'LicenseIncluded' (regular price inclusive of a new SQL license) and 'BasePrice' (discounted AHB price for bringing your own SQL licenses).
  final String? licenseType,

  /// Resource location.
  final String? location,

  /// Specifies maintenance configuration id to apply to this managed instance.
  final String? maintenanceConfigurationId,

  /// Minimal TLS version. Allowed values: 'None', '1.0', '1.1', '1.2'
  final String? minimalTlsVersion,

  /// Resource name.
  final String? name,

  /// Pricing model of Managed Instance.
  final String? pricingModel,

  /// The resource id of a user assigned identity to be used by default.
  final String? primaryUserAssignedIdentityId,

  /// List of private endpoint connections on a managed instance.
  final List<ManagedInstancePecPropertyResponse>? privateEndpointConnections,

  /// Provisioning state of managed instance.
  final String? provisioningState,

  /// Connection type used for connecting to the instance.
  final String? proxyOverride,

  /// Whether or not the public data endpoint is enabled.
  final bool? publicDataEndpointEnabled,

  /// The storage account type to be used to store backups for this instance. The options are Local (LocallyRedundantStorage), Zone (ZoneRedundantStorage), Geo (GeoRedundantStorage) and GeoZone(GeoZoneRedundantStorage)
  final String? requestedBackupStorageRedundancy,

  /// The managed instance's service principal.
  final ServicePrincipalResponse? servicePrincipal,

  /// Managed instance SKU. Allowed values for sku.name: GP_Gen5, GP_G8IM, GP_G8IH, BC_Gen5, BC_G8IM, BC_G8IH
  final SkuResponse? sku,

  /// The state of the managed instance.
  final String? state,

  /// Storage IOps. Minimum value: 300. Maximum value: 80000. Increments of 1 IOps allowed only. Maximum value depends on the selected hardware family and number of vCores.
  final int? storageIOps,

  /// Storage size in GB. Minimum value: 32. Maximum value: 16384. Increments of 32 GB allowed only. Maximum value depends on the selected hardware family and number of vCores.
  final int? storageSizeInGB,

  /// Storage throughput MBps parameter is not supported in the instance create/update operation.
  final int? storageThroughputMBps,

  /// Subnet resource ID for the managed instance.
  final String? subnetId,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Id of the timezone. Allowed values are timezones supported by Windows.
  /// Windows keeps details on supported timezones, including the id, in registry under
  /// KEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Time Zones.
  /// You can get those registry values via SQL Server by querying SELECT name AS timezone_id FROM sys.time_zone_info.
  /// List of Ids can also be obtained by executing [System.TimeZoneInfo]::GetSystemTimeZones() in PowerShell.
  /// An example of valid timezone id is "Pacific Standard Time" or "W. Europe Standard Time".
  final String? timezoneId,

  /// Resource type.
  final String? type,

  /// The number of vCores. Allowed values: 8, 16, 24, 32, 40, 64, 80.
  final int? vCores,

  /// Virtual cluster resource id for the Managed Instance.
  final String? virtualClusterId,

  /// Whether or not the multi-az is enabled.
  final bool? zoneRedundant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'administrators': ?administrators?.toMap(),
      'authenticationMetadata': ?authenticationMetadata,
      'azureApiVersion': ?azureApiVersion,
      'collation': ?collation,
      'createTime': ?createTime,
      'currentBackupStorageRedundancy': ?currentBackupStorageRedundancy,
      'databaseFormat': ?databaseFormat,
      'dnsZone': ?dnsZone,
      'externalGovernanceStatus': ?externalGovernanceStatus,
      'fullyQualifiedDomainName': ?fullyQualifiedDomainName,
      'hybridSecondaryUsage': ?hybridSecondaryUsage,
      'hybridSecondaryUsageDetected': ?hybridSecondaryUsageDetected,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'instancePoolId': ?instancePoolId,
      'isGeneralPurposeV2': ?isGeneralPurposeV2,
      'keyId': ?keyId,
      'licenseType': ?licenseType,
      'location': ?location,
      'maintenanceConfigurationId': ?maintenanceConfigurationId,
      'minimalTlsVersion': ?minimalTlsVersion,
      'name': ?name,
      'pricingModel': ?pricingModel,
      'primaryUserAssignedIdentityId': ?primaryUserAssignedIdentityId,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ManagedInstancePecPropertyResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'proxyOverride': ?proxyOverride,
      'publicDataEndpointEnabled': ?publicDataEndpointEnabled,
      'requestedBackupStorageRedundancy': ?requestedBackupStorageRedundancy,
      'servicePrincipal': ?servicePrincipal?.toMap(),
      'sku': ?sku?.toMap(),
      'state': ?state,
      'storageIOps': ?storageIOps,
      'storageSizeInGB': ?storageSizeInGB,
      'storageThroughputMBps': ?storageThroughputMBps,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'timezoneId': ?timezoneId,
      'type': ?type,
      'vCores': ?vCores,
      'virtualClusterId': ?virtualClusterId,
      'zoneRedundant': ?zoneRedundant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      administrators: pulumi.decodeNullableObject(
        map['administrators'],
        ManagedInstanceExternalAdministratorResponse.fromMap,
      ),
      authenticationMetadata: pulumi.decodeOptional(
        map['authenticationMetadata'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      collation: pulumi.decodeOptional(map['collation'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      currentBackupStorageRedundancy: pulumi.decodeOptional(
        map['currentBackupStorageRedundancy'],
        pulumi.decodeString,
      ),
      databaseFormat: pulumi.decodeOptional(
        map['databaseFormat'],
        pulumi.decodeString,
      ),
      dnsZone: pulumi.decodeOptional(map['dnsZone'], pulumi.decodeString),
      externalGovernanceStatus: pulumi.decodeOptional(
        map['externalGovernanceStatus'],
        pulumi.decodeString,
      ),
      fullyQualifiedDomainName: pulumi.decodeOptional(
        map['fullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      hybridSecondaryUsage: pulumi.decodeOptional(
        map['hybridSecondaryUsage'],
        pulumi.decodeString,
      ),
      hybridSecondaryUsageDetected: pulumi.decodeOptional(
        map['hybridSecondaryUsageDetected'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ResourceIdentityResponse.fromMap,
      ),
      instancePoolId: pulumi.decodeOptional(
        map['instancePoolId'],
        pulumi.decodeString,
      ),
      isGeneralPurposeV2: pulumi.decodeOptional(
        map['isGeneralPurposeV2'],
        pulumi.decodeBool,
      ),
      keyId: pulumi.decodeOptional(map['keyId'], pulumi.decodeString),
      licenseType: pulumi.decodeOptional(
        map['licenseType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maintenanceConfigurationId: pulumi.decodeOptional(
        map['maintenanceConfigurationId'],
        pulumi.decodeString,
      ),
      minimalTlsVersion: pulumi.decodeOptional(
        map['minimalTlsVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pricingModel: pulumi.decodeOptional(
        map['pricingModel'],
        pulumi.decodeString,
      ),
      primaryUserAssignedIdentityId: pulumi.decodeOptional(
        map['primaryUserAssignedIdentityId'],
        pulumi.decodeString,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedInstancePecPropertyResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      proxyOverride: pulumi.decodeOptional(
        map['proxyOverride'],
        pulumi.decodeString,
      ),
      publicDataEndpointEnabled: pulumi.decodeOptional(
        map['publicDataEndpointEnabled'],
        pulumi.decodeBool,
      ),
      requestedBackupStorageRedundancy: pulumi.decodeOptional(
        map['requestedBackupStorageRedundancy'],
        pulumi.decodeString,
      ),
      servicePrincipal: pulumi.decodeNullableObject(
        map['servicePrincipal'],
        ServicePrincipalResponse.fromMap,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      storageIOps: pulumi.decodeOptional(map['storageIOps'], pulumi.decodeInt),
      storageSizeInGB: pulumi.decodeOptional(
        map['storageSizeInGB'],
        pulumi.decodeInt,
      ),
      storageThroughputMBps: pulumi.decodeOptional(
        map['storageThroughputMBps'],
        pulumi.decodeInt,
      ),
      subnetId: pulumi.decodeOptional(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timezoneId: pulumi.decodeOptional(map['timezoneId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vCores: pulumi.decodeOptional(map['vCores'], pulumi.decodeInt),
      virtualClusterId: pulumi.decodeOptional(
        map['virtualClusterId'],
        pulumi.decodeString,
      ),
      zoneRedundant: pulumi.decodeOptional(
        map['zoneRedundant'],
        pulumi.decodeBool,
      ),
    );
  }
}
