// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'accepted_audiences.dart';
import 'azure_sku.dart';
import 'callout_policy.dart';
import 'identity.dart';
import 'key_vault_properties.dart';
import 'language_extensions_list.dart';
import 'optimized_autoscale.dart';
import 'trusted_external_tenant.dart';
import 'virtual_network_configuration.dart';

/// {@template pulumi_kusto_cluster_args_doc}
/// The set of arguments for Cluster.
/// {@endtemplate}
/// {@macro pulumi_kusto_cluster_args_doc}
class ClusterArgs {
  /// The cluster's accepted audiences.
  final pulumi.Input<List<AcceptedAudiences>?>? acceptedAudiences;

  /// List of allowed FQDNs(Fully Qualified Domain Name) for egress from Cluster.
  final pulumi.Input<List<String>?>? allowedFqdnList;

  /// The list of ips in the format of CIDR allowed to connect to the cluster.
  final pulumi.Input<List<String>?>? allowedIpRangeList;

  /// List of callout policies for egress from Cluster.
  final pulumi.Input<List<CalloutPolicy>?>? calloutPolicies;

  /// The name of the Kusto cluster.
  final pulumi.Input<String?>? clusterName;

  /// A boolean value that indicates if the cluster could be automatically stopped (due to lack of data or no activity for many days).
  final pulumi.Input<bool?>? enableAutoStop;

  /// A boolean value that indicates if the cluster's disks are encrypted.
  final pulumi.Input<bool?>? enableDiskEncryption;

  /// A boolean value that indicates if double encryption is enabled.
  final pulumi.Input<bool?>? enableDoubleEncryption;

  /// A boolean value that indicates if the purge operations are enabled.
  final pulumi.Input<bool?>? enablePurge;

  /// A boolean value that indicates if the streaming ingest is enabled.
  final pulumi.Input<bool?>? enableStreamingIngest;

  /// The engine type
  final pulumi.Input<dynamic>? engineType;

  /// The identity of the cluster, if configured.
  final pulumi.Input<Identity?>? identity;

  /// KeyVault properties for the cluster encryption.
  final pulumi.Input<KeyVaultProperties?>? keyVaultProperties;

  /// List of the cluster's language extensions.
  final pulumi.Input<LanguageExtensionsList?>? languageExtensions;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Optimized auto scale definition.
  final pulumi.Input<OptimizedAutoscale?>? optimizedAutoscale;

  /// Indicates what public IP type to create - IPv4 (default), or DualStack (both IPv4 and IPv6)
  final pulumi.Input<dynamic>? publicIPType;

  /// Public network access to the cluster is enabled by default. When disabled, only private endpoint connection to the cluster is allowed
  final pulumi.Input<dynamic>? publicNetworkAccess;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Whether or not to restrict outbound network access.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  final pulumi.Input<dynamic>? restrictOutboundNetworkAccess;

  /// The SKU of the cluster.
  final pulumi.Input<AzureSku> sku;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The cluster's external tenants.
  final pulumi.Input<List<TrustedExternalTenant>?>? trustedExternalTenants;

  /// Virtual Cluster graduation properties
  final pulumi.Input<String?>? virtualClusterGraduationProperties;

  /// Virtual network definition.
  final pulumi.Input<VirtualNetworkConfiguration?>? virtualNetworkConfiguration;

  /// The availability zones of the cluster.
  final pulumi.Input<List<String>?>? zones;

  /// Creates a new [ClusterArgs].
  /// [acceptedAudiences] The cluster's accepted audiences.
  /// [allowedFqdnList] List of allowed FQDNs(Fully Qualified Domain Name) for egress from Cluster.
  /// [allowedIpRangeList] The list of ips in the format of CIDR allowed to connect to the cluster.
  /// [calloutPolicies] List of callout policies for egress from Cluster.
  /// [clusterName] The name of the Kusto cluster.
  /// [enableAutoStop] A boolean value that indicates if the cluster could be automatically stopped (due to lack of data or no activity for many days).
  /// [enableDiskEncryption] A boolean value that indicates if the cluster's disks are encrypted.
  /// [enableDoubleEncryption] A boolean value that indicates if double encryption is enabled.
  /// [enablePurge] A boolean value that indicates if the purge operations are enabled.
  /// [enableStreamingIngest] A boolean value that indicates if the streaming ingest is enabled.
  /// [engineType] The engine type
  /// [identity] The identity of the cluster, if configured.
  /// [keyVaultProperties] KeyVault properties for the cluster encryption.
  /// [languageExtensions] List of the cluster's language extensions.
  /// [location] The geo-location where the resource lives
  /// [optimizedAutoscale] Optimized auto scale definition.
  /// [publicIPType] Indicates what public IP type to create - IPv4 (default), or DualStack (both IPv4 and IPv6)
  /// [publicNetworkAccess] Public network access to the cluster is enabled by default. When disabled, only private endpoint connection to the cluster is allowed
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [restrictOutboundNetworkAccess] Whether or not to restrict outbound network access.  Value is optional but if passed in, must be 'Enabled' or 'Disabled'
  /// [sku] The SKU of the cluster.
  /// [tags] Resource tags.
  /// [trustedExternalTenants] The cluster's external tenants.
  /// [virtualClusterGraduationProperties] Virtual Cluster graduation properties
  /// [virtualNetworkConfiguration] Virtual network definition.
  /// [zones] The availability zones of the cluster.
  new({
    this.acceptedAudiences,
    this.allowedFqdnList,
    this.allowedIpRangeList,
    this.calloutPolicies,
    this.clusterName,
    pulumi.Input<bool?>? enableAutoStop,
    pulumi.Input<bool?>? enableDiskEncryption,
    pulumi.Input<bool?>? enableDoubleEncryption,
    pulumi.Input<bool?>? enablePurge,
    pulumi.Input<bool?>? enableStreamingIngest,
    pulumi.Input<dynamic>? engineType,
    this.identity,
    this.keyVaultProperties,
    this.languageExtensions,
    this.location,
    this.optimizedAutoscale,
    pulumi.Input<dynamic>? publicIPType,
    pulumi.Input<dynamic>? publicNetworkAccess,
    required this.resourceGroupName,
    pulumi.Input<dynamic>? restrictOutboundNetworkAccess,
    required this.sku,
    this.tags,
    this.trustedExternalTenants,
    this.virtualClusterGraduationProperties,
    this.virtualNetworkConfiguration,
    this.zones,
  }) : enableAutoStop = enableAutoStop ?? pulumi.Input.fromValue(true),
       enableDiskEncryption =
           enableDiskEncryption ?? pulumi.Input.fromValue(false),
       enableDoubleEncryption =
           enableDoubleEncryption ?? pulumi.Input.fromValue(false),
       enablePurge = enablePurge ?? pulumi.Input.fromValue(false),
       enableStreamingIngest =
           enableStreamingIngest ?? pulumi.Input.fromValue(false),
       engineType = engineType ?? pulumi.Input.fromValue('V3'),
       publicIPType = publicIPType ?? pulumi.Input.fromValue('IPv4'),
       publicNetworkAccess =
           publicNetworkAccess ?? pulumi.Input.fromValue('Enabled'),
       restrictOutboundNetworkAccess =
           restrictOutboundNetworkAccess ?? pulumi.Input.fromValue('Disabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptedAudiences':
          ?pulumi.Input.mapOptionalInputValue<
            List<AcceptedAudiences>,
            List<Map<String, dynamic>>
          >(
            acceptedAudiences,
            (value) =>
                pulumi.Input.encodeList<
                  AcceptedAudiences,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'allowedFqdnList': ?allowedFqdnList,
      'allowedIpRangeList': ?allowedIpRangeList,
      'calloutPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<CalloutPolicy>,
            List<Map<String, dynamic>>
          >(
            calloutPolicies,
            (value) =>
                pulumi.Input.encodeList<CalloutPolicy, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'clusterName': ?clusterName,
      'enableAutoStop': ?enableAutoStop,
      'enableDiskEncryption': ?enableDiskEncryption,
      'enableDoubleEncryption': ?enableDoubleEncryption,
      'enablePurge': ?enablePurge,
      'enableStreamingIngest': ?enableStreamingIngest,
      'engineType': ?engineType,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'keyVaultProperties':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultProperties,
            Map<String, dynamic>
          >(keyVaultProperties, (value) => value.toMap()),
      'languageExtensions':
          ?pulumi.Input.mapOptionalInputValue<
            LanguageExtensionsList,
            Map<String, dynamic>
          >(languageExtensions, (value) => value.toMap()),
      'location': ?location,
      'optimizedAutoscale':
          ?pulumi.Input.mapOptionalInputValue<
            OptimizedAutoscale,
            Map<String, dynamic>
          >(optimizedAutoscale, (value) => value.toMap()),
      'publicIPType': ?publicIPType,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'restrictOutboundNetworkAccess': ?restrictOutboundNetworkAccess,
      'sku': pulumi.Input.mapInputValue<AzureSku, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'tags': ?tags,
      'trustedExternalTenants':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrustedExternalTenant>,
            List<Map<String, dynamic>>
          >(
            trustedExternalTenants,
            (value) =>
                pulumi.Input.encodeList<
                  TrustedExternalTenant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualClusterGraduationProperties': ?virtualClusterGraduationProperties,
      'virtualNetworkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNetworkConfiguration,
            Map<String, dynamic>
          >(virtualNetworkConfiguration, (value) => value.toMap()),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptedAudiences: pulumi.decodeOptionalInput(
        map['acceptedAudiences'],
        (value) => pulumi.decodeObjectList(value, AcceptedAudiences.fromMap),
      ),
      allowedFqdnList: pulumi.decodeOptionalInput(
        map['allowedFqdnList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowedIpRangeList: pulumi.decodeOptionalInput(
        map['allowedIpRangeList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      calloutPolicies: pulumi.decodeOptionalInput(
        map['calloutPolicies'],
        (value) => pulumi.decodeObjectList(value, CalloutPolicy.fromMap),
      ),
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      enableAutoStop: pulumi.decodeOptionalInput(
        map['enableAutoStop'],
        pulumi.decodeBool,
      ),
      enableDiskEncryption: pulumi.decodeOptionalInput(
        map['enableDiskEncryption'],
        pulumi.decodeBool,
      ),
      enableDoubleEncryption: pulumi.decodeOptionalInput(
        map['enableDoubleEncryption'],
        pulumi.decodeBool,
      ),
      enablePurge: pulumi.decodeOptionalInput(
        map['enablePurge'],
        pulumi.decodeBool,
      ),
      enableStreamingIngest: pulumi.decodeOptionalInput(
        map['enableStreamingIngest'],
        pulumi.decodeBool,
      ),
      engineType: pulumi.decodeOptionalInput(
        map['engineType'],
        (value) => value,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      keyVaultProperties: pulumi.decodeOptionalObjectInput(
        map['keyVaultProperties'],
        KeyVaultProperties.fromMap,
      ),
      languageExtensions: pulumi.decodeOptionalObjectInput(
        map['languageExtensions'],
        LanguageExtensionsList.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      optimizedAutoscale: pulumi.decodeOptionalObjectInput(
        map['optimizedAutoscale'],
        OptimizedAutoscale.fromMap,
      ),
      publicIPType: pulumi.decodeOptionalInput(
        map['publicIPType'],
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
      restrictOutboundNetworkAccess: pulumi.decodeOptionalInput(
        map['restrictOutboundNetworkAccess'],
        (value) => value,
      ),
      sku: pulumi.decodeObjectInput(map['sku'], AzureSku.fromMap),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trustedExternalTenants: pulumi.decodeOptionalInput(
        map['trustedExternalTenants'],
        (value) =>
            pulumi.decodeObjectList(value, TrustedExternalTenant.fromMap),
      ),
      virtualClusterGraduationProperties: pulumi.decodeOptionalInput(
        map['virtualClusterGraduationProperties'],
        pulumi.decodeString,
      ),
      virtualNetworkConfiguration: pulumi.decodeOptionalObjectInput(
        map['virtualNetworkConfiguration'],
        VirtualNetworkConfiguration.fromMap,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
