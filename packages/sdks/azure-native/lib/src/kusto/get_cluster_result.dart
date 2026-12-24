// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accepted_audiences_response.dart';
import 'azure_sku_response.dart';
import 'callout_policy_response.dart';
import 'identity_response.dart';
import 'key_vault_properties_response.dart';
import 'language_extensions_list_response.dart';
import 'migration_cluster_properties_response.dart';
import 'optimized_autoscale_response.dart';
import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';
import 'trusted_external_tenant_response.dart';
import 'virtual_network_configuration_response.dart';

/// Result data returned by getCluster.
class GetClusterResult {
  /// The cluster's accepted audiences.
  final List<AcceptedAudiencesResponse>? acceptedAudiences;

  /// List of allowed FQDNs(Fully Qualified Domain Name) for egress from Cluster.
  final List<String>? allowedFqdnList;

  /// The list of ips in the format of CIDR allowed to connect to the cluster.
  final List<String>? allowedIpRangeList;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// List of callout policies for egress from Cluster.
  final List<CalloutPolicyResponse>? calloutPolicies;

  /// The cluster data ingestion URI.
  final String? dataIngestionUri;

  /// A boolean value that indicates if the cluster could be automatically stopped (due to lack of data or no activity for many days).
  final bool? enableAutoStop;

  /// A boolean value that indicates if the cluster's disks are encrypted.
  final bool? enableDiskEncryption;

  /// A boolean value that indicates if double encryption is enabled.
  final bool? enableDoubleEncryption;

  /// A boolean value that indicates if the purge operations are enabled.
  final bool? enablePurge;

  /// A boolean value that indicates if the streaming ingest is enabled.
  final bool? enableStreamingIngest;

  /// The engine type
  final String? engineType;

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The identity of the cluster, if configured.
  final IdentityResponse? identity;

  /// KeyVault properties for the cluster encryption.
  final KeyVaultPropertiesResponse? keyVaultProperties;

  /// List of the cluster's language extensions.
  final LanguageExtensionsListResponse? languageExtensions;

  /// The geo-location where the resource lives
  final String? location;

  /// Properties of the peer cluster involved in a migration to/from this cluster.
  final MigrationClusterPropertiesResponse? migrationCluster;

  /// The name of the resource
  final String? name;

  /// Optimized auto scale definition.
  final OptimizedAutoscaleResponse? optimizedAutoscale;

  /// A list of private endpoint connections.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections;

  /// The provisioned state of the resource.
  final String? provisioningState;

  /// Indicates what public IP type to create - IPv4 (default), or DualStack (both IPv4 and IPv6)
  final String? publicIPType;

  /// Public network access to the cluster is enabled by default. When disabled, only private endpoint connection to the cluster is allowed
  final String? publicNetworkAccess;

  /// Whether or not to restrict outbound network access.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  final String? restrictOutboundNetworkAccess;

  /// The SKU of the cluster.
  final AzureSkuResponse? sku;

  /// The state of the resource.
  final String? state;

  /// The reason for the cluster's current state.
  final String? stateReason;

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The cluster's external tenants.
  final List<TrustedExternalTenantResponse>? trustedExternalTenants;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// The cluster URI.
  final String? uri;

  /// Virtual network definition.
  final VirtualNetworkConfigurationResponse? virtualNetworkConfiguration;

  /// Indicates whether the cluster is zonal or non-zonal.
  final String? zoneStatus;

  /// The availability zones of the cluster.
  final List<String>? zones;

  /// Creates a new [GetClusterResult].
  /// [acceptedAudiences] The cluster's accepted audiences.
  /// [allowedFqdnList] List of allowed FQDNs(Fully Qualified Domain Name) for egress from Cluster.
  /// [allowedIpRangeList] The list of ips in the format of CIDR allowed to connect to the cluster.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [calloutPolicies] List of callout policies for egress from Cluster.
  /// [dataIngestionUri] The cluster data ingestion URI.
  /// [enableAutoStop] A boolean value that indicates if the cluster could be automatically stopped (due to lack of data or no activity for many days).
  /// [enableDiskEncryption] A boolean value that indicates if the cluster's disks are encrypted.
  /// [enableDoubleEncryption] A boolean value that indicates if double encryption is enabled.
  /// [enablePurge] A boolean value that indicates if the purge operations are enabled.
  /// [enableStreamingIngest] A boolean value that indicates if the streaming ingest is enabled.
  /// [engineType] The engine type
  /// [etag] A unique read-only string that changes whenever the resource is updated.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] The identity of the cluster, if configured.
  /// [keyVaultProperties] KeyVault properties for the cluster encryption.
  /// [languageExtensions] List of the cluster's language extensions.
  /// [location] The geo-location where the resource lives
  /// [migrationCluster] Properties of the peer cluster involved in a migration to/from this cluster.
  /// [name] The name of the resource
  /// [optimizedAutoscale] Optimized auto scale definition.
  /// [privateEndpointConnections] A list of private endpoint connections.
  /// [provisioningState] The provisioned state of the resource.
  /// [publicIPType] Indicates what public IP type to create - IPv4 (default), or DualStack (both IPv4 and IPv6)
  /// [publicNetworkAccess] Public network access to the cluster is enabled by default. When disabled, only private endpoint connection to the cluster is allowed
  /// [restrictOutboundNetworkAccess] Whether or not to restrict outbound network access.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  /// [sku] The SKU of the cluster.
  /// [state] The state of the resource.
  /// [stateReason] The reason for the cluster's current state.
  /// [systemData] Metadata pertaining to creation and last modification of the resource.
  /// [tags] Resource tags.
  /// [trustedExternalTenants] The cluster's external tenants.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  /// [uri] The cluster URI.
  /// [virtualNetworkConfiguration] Virtual network definition.
  /// [zoneStatus] Indicates whether the cluster is zonal or non-zonal.
  /// [zones] The availability zones of the cluster.
  new({
    this.acceptedAudiences,
    this.allowedFqdnList,
    this.allowedIpRangeList,
    this.azureApiVersion,
    this.calloutPolicies,
    this.dataIngestionUri,
    bool? enableAutoStop,
    bool? enableDiskEncryption,
    bool? enableDoubleEncryption,
    bool? enablePurge,
    bool? enableStreamingIngest,
    String? engineType,
    this.etag,
    this.id,
    this.identity,
    this.keyVaultProperties,
    this.languageExtensions,
    this.location,
    this.migrationCluster,
    this.name,
    this.optimizedAutoscale,
    this.privateEndpointConnections,
    this.provisioningState,
    String? publicIPType,
    String? publicNetworkAccess,
    String? restrictOutboundNetworkAccess,
    this.sku,
    this.state,
    this.stateReason,
    this.systemData,
    this.tags,
    this.trustedExternalTenants,
    this.type,
    this.uri,
    this.virtualNetworkConfiguration,
    this.zoneStatus,
    this.zones,
  }) : enableAutoStop = enableAutoStop ?? true,
       enableDiskEncryption = enableDiskEncryption ?? false,
       enableDoubleEncryption = enableDoubleEncryption ?? false,
       enablePurge = enablePurge ?? false,
       enableStreamingIngest = enableStreamingIngest ?? false,
       engineType = engineType ?? 'V3',
       publicIPType = publicIPType ?? 'IPv4',
       publicNetworkAccess = publicNetworkAccess ?? 'Enabled',
       restrictOutboundNetworkAccess =
           restrictOutboundNetworkAccess ?? 'Disabled';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedAudiences': ?switch (acceptedAudiences) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            AcceptedAudiencesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'allowedFqdnList': ?allowedFqdnList,
      'allowedIpRangeList': ?allowedIpRangeList,
      'azureApiVersion': ?azureApiVersion,
      'calloutPolicies': ?switch (calloutPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CalloutPolicyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dataIngestionUri': ?dataIngestionUri,
      'enableAutoStop': ?enableAutoStop,
      'enableDiskEncryption': ?enableDiskEncryption,
      'enableDoubleEncryption': ?enableDoubleEncryption,
      'enablePurge': ?enablePurge,
      'enableStreamingIngest': ?enableStreamingIngest,
      'engineType': ?engineType,
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'keyVaultProperties': ?keyVaultProperties?.toMap(),
      'languageExtensions': ?languageExtensions?.toMap(),
      'location': ?location,
      'migrationCluster': ?migrationCluster?.toMap(),
      'name': ?name,
      'optimizedAutoscale': ?optimizedAutoscale?.toMap(),
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicIPType': ?publicIPType,
      'publicNetworkAccess': ?publicNetworkAccess,
      'restrictOutboundNetworkAccess': ?restrictOutboundNetworkAccess,
      'sku': ?sku?.toMap(),
      'state': ?state,
      'stateReason': ?stateReason,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'trustedExternalTenants': ?switch (trustedExternalTenants) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            TrustedExternalTenantResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'type': ?type,
      'uri': ?uri,
      'virtualNetworkConfiguration': ?virtualNetworkConfiguration?.toMap(),
      'zoneStatus': ?zoneStatus,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedAudiences: pulumi.decodeOptional(
        map['acceptedAudiences'],
        (value) =>
            pulumi.decodeObjectList(value, AcceptedAudiencesResponse.fromMap),
      ),
      allowedFqdnList: pulumi.decodeOptional(
        map['allowedFqdnList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedIpRangeList: pulumi.decodeOptional(
        map['allowedIpRangeList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      calloutPolicies: pulumi.decodeOptional(
        map['calloutPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, CalloutPolicyResponse.fromMap),
      ),
      dataIngestionUri: pulumi.decodeOptional(
        map['dataIngestionUri'],
        pulumi.decodeString,
      ),
      enableAutoStop: pulumi.decodeOptional(
        map['enableAutoStop'],
        pulumi.decodeBool,
      ),
      enableDiskEncryption: pulumi.decodeOptional(
        map['enableDiskEncryption'],
        pulumi.decodeBool,
      ),
      enableDoubleEncryption: pulumi.decodeOptional(
        map['enableDoubleEncryption'],
        pulumi.decodeBool,
      ),
      enablePurge: pulumi.decodeOptional(map['enablePurge'], pulumi.decodeBool),
      enableStreamingIngest: pulumi.decodeOptional(
        map['enableStreamingIngest'],
        pulumi.decodeBool,
      ),
      engineType: pulumi.decodeOptional(map['engineType'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        IdentityResponse.fromMap,
      ),
      keyVaultProperties: pulumi.decodeNullableObject(
        map['keyVaultProperties'],
        KeyVaultPropertiesResponse.fromMap,
      ),
      languageExtensions: pulumi.decodeNullableObject(
        map['languageExtensions'],
        LanguageExtensionsListResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      migrationCluster: pulumi.decodeNullableObject(
        map['migrationCluster'],
        MigrationClusterPropertiesResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      optimizedAutoscale: pulumi.decodeNullableObject(
        map['optimizedAutoscale'],
        OptimizedAutoscaleResponse.fromMap,
      ),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicIPType: pulumi.decodeOptional(
        map['publicIPType'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      restrictOutboundNetworkAccess: pulumi.decodeOptional(
        map['restrictOutboundNetworkAccess'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], AzureSkuResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      stateReason: pulumi.decodeOptional(
        map['stateReason'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedExternalTenants: pulumi.decodeOptional(
        map['trustedExternalTenants'],
        (value) => pulumi.decodeObjectList(
          value,
          TrustedExternalTenantResponse.fromMap,
        ),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uri: pulumi.decodeOptional(map['uri'], pulumi.decodeString),
      virtualNetworkConfiguration: pulumi.decodeNullableObject(
        map['virtualNetworkConfiguration'],
        VirtualNetworkConfigurationResponse.fromMap,
      ),
      zoneStatus: pulumi.decodeOptional(map['zoneStatus'], pulumi.decodeString),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
