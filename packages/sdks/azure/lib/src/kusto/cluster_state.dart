// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_identity.dart';
import 'cluster_language_extension.dart';
import 'cluster_optimized_auto_scale.dart';
import 'cluster_sku.dart';
import 'cluster_virtual_network_configuration.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// List of allowed FQDNs (Fully Qualified Domain Name) for egress from Cluster.
  final pulumi.Input<List<String>?>? allowedFqdns,

  /// The list of ips in the format of CIDR allowed to connect to the cluster.
  final pulumi.Input<List<String>?>? allowedIpRanges,

  /// Specifies if the cluster could be automatically stopped (due to lack of data or no activity for many days). Defaults to `true`.
  final pulumi.Input<bool?>? autoStopEnabled,

  /// The Kusto Cluster URI to be used for data ingestion.
  final pulumi.Input<String?>? dataIngestionUri,

  /// Specifies if the cluster's disks are encrypted. Defaults to `false`.
  final pulumi.Input<bool?>? diskEncryptionEnabled,

  /// Is the cluster's double encryption enabled? Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? doubleEncryptionEnabled,

  /// An `identity` block as defined below.
  final pulumi.Input<ClusterIdentity?>? identity,

  /// A `languageExtension` block as defined below.
  final pulumi.Input<List<ClusterLanguageExtension>?>? languageExtension,
  final pulumi.Input<List<ClusterLanguageExtension>?>? languageExtensions,

  /// The location where the Kusto Cluster should be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the Kusto Cluster to create. Only lowercase Alphanumeric characters allowed, starting with a letter. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// An `optimizedAutoScale` block as defined below.
  final pulumi.Input<ClusterOptimizedAutoScale?>? optimizedAutoScale,

  /// Whether to restrict outbound network access. Defaults to `false`.
  final pulumi.Input<bool?>? outboundNetworkAccessRestricted,

  /// Indicates what public IP type to create - IPv4 (default), or DualStack (both IPv4 and IPv6). Defaults to `IPv4`.
  final pulumi.Input<String?>? publicIpType,

  /// Is the public network access enabled? Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// Specifies if the purge operations are enabled. Defaults to `false`.
  final pulumi.Input<bool?>? purgeEnabled,

  /// Specifies the Resource Group where the Kusto Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `sku` block as defined below.
  final pulumi.Input<ClusterSku?>? sku,

  /// Specifies if the streaming ingest is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? streamingIngestionEnabled,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies a list of tenant IDs that are trusted by the cluster. Default setting trusts all other tenants. Use `trustedExternalTenants = ["*"]` to explicitly allow all other tenants, `trustedExternalTenants = ["MyTenantOnly"]` for only your tenant or `trustedExternalTenants = ["&lt;tenantId1&gt;", "&lt;tenantIdx&gt;"]` to allow specific other tenants.
  ///
  /// &gt; **Note:** In v3.0 of `azurerm` a new or updated Kusto Cluster will only allow your own tenant by default. Explicit configuration of this setting will change from `trustedExternalTenants = ["MyTenantOnly"]` to `trustedExternalTenants = []`.
  final pulumi.Input<List<String>?>? trustedExternalTenants,

  /// The FQDN of the Azure Kusto Cluster.
  final pulumi.Input<String?>? uri,
  final pulumi.Input<ClusterVirtualNetworkConfiguration?>?
  virtualNetworkConfiguration,

  /// Specifies a list of Availability Zones in which this Kusto Cluster should be located. Changing this forces a new Kusto Cluster to be created.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedFqdns': ?allowedFqdns,
      'allowedIpRanges': ?allowedIpRanges,
      'autoStopEnabled': ?autoStopEnabled,
      'dataIngestionUri': ?dataIngestionUri,
      'diskEncryptionEnabled': ?diskEncryptionEnabled,
      'doubleEncryptionEnabled': ?doubleEncryptionEnabled,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'languageExtension':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterLanguageExtension>,
            List<Map<String, dynamic>>
          >(
            languageExtension,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterLanguageExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'languageExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterLanguageExtension>,
            List<Map<String, dynamic>>
          >(
            languageExtensions,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterLanguageExtension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'optimizedAutoScale':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterOptimizedAutoScale,
            Map<String, dynamic>
          >(optimizedAutoScale, (value) => value.toMap()),
      'outboundNetworkAccessRestricted': ?outboundNetworkAccessRestricted,
      'publicIpType': ?publicIpType,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'purgeEnabled': ?purgeEnabled,
      'resourceGroupName': ?resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<ClusterSku, Map<String, dynamic>>(
            sku,
            (value) => value.toMap(),
          ),
      'streamingIngestionEnabled': ?streamingIngestionEnabled,
      'tags': ?tags,
      'trustedExternalTenants': ?trustedExternalTenants,
      'uri': ?uri,
      'virtualNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterVirtualNetworkConfiguration,
            Map<String, dynamic>
          >(virtualNetworkConfiguration, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedFqdns: pulumi.decodeOptionalInput(
        map['allowedFqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedIpRanges: pulumi.decodeOptionalInput(
        map['allowedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoStopEnabled: pulumi.decodeOptionalInput(
        map['autoStopEnabled'],
        pulumi.decodeBool,
      ),
      dataIngestionUri: pulumi.decodeOptionalInput(
        map['dataIngestionUri'],
        pulumi.decodeString,
      ),
      diskEncryptionEnabled: pulumi.decodeOptionalInput(
        map['diskEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      doubleEncryptionEnabled: pulumi.decodeOptionalInput(
        map['doubleEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ClusterIdentity.fromMap,
      ),
      languageExtension: pulumi.decodeOptionalInput(
        map['languageExtension'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterLanguageExtension.fromMap),
      ),
      languageExtensions: pulumi.decodeOptionalInput(
        map['languageExtensions'],
        (value) =>
            pulumi.decodeObjectList(value, ClusterLanguageExtension.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      optimizedAutoScale: pulumi.decodeOptionalObjectInput(
        map['optimizedAutoScale'],
        ClusterOptimizedAutoScale.fromMap,
      ),
      outboundNetworkAccessRestricted: pulumi.decodeOptionalInput(
        map['outboundNetworkAccessRestricted'],
        pulumi.decodeBool,
      ),
      publicIpType: pulumi.decodeOptionalInput(
        map['publicIpType'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      purgeEnabled: pulumi.decodeOptionalInput(
        map['purgeEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], ClusterSku.fromMap),
      streamingIngestionEnabled: pulumi.decodeOptionalInput(
        map['streamingIngestionEnabled'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedExternalTenants: pulumi.decodeOptionalInput(
        map['trustedExternalTenants'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
      virtualNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkConfiguration'],
        ClusterVirtualNetworkConfiguration.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
