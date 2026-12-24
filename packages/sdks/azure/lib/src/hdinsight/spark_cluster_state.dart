// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spark_cluster_component_version.dart';
import 'spark_cluster_compute_isolation.dart';
import 'spark_cluster_disk_encryption.dart';
import 'spark_cluster_extension.dart';
import 'spark_cluster_gateway.dart';
import 'spark_cluster_metastores.dart';
import 'spark_cluster_monitor.dart';
import 'spark_cluster_network.dart';
import 'spark_cluster_private_link_configuration.dart';
import 'spark_cluster_roles.dart';
import 'spark_cluster_security_profile.dart';
import 'spark_cluster_storage_account.dart';
import 'spark_cluster_storage_account_gen2.dart';

/// Input properties used for looking up and filtering SparkCluster resources.
class const SparkClusterState({
  /// Specifies the Version of HDInsights which should be used for this Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? clusterVersion,

  /// A `componentVersion` block as defined below.
  final pulumi.Input<SparkClusterComponentVersion?>? componentVersion,

  /// A `computeIsolation` block as defined below.
  final pulumi.Input<SparkClusterComputeIsolation?>? computeIsolation,

  /// One or more `diskEncryption` block as defined below.
  final pulumi.Input<List<SparkClusterDiskEncryption>?>? diskEncryptions,

  /// Whether encryption in transit is enabled for this Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? encryptionInTransitEnabled,

  /// An `extension` block as defined below.
  final pulumi.Input<SparkClusterExtension?>? extension,

  /// A `gateway` block as defined below.
  final pulumi.Input<SparkClusterGateway?>? gateway,

  /// The HTTPS Connectivity Endpoint for this HDInsight Spark Cluster.
  final pulumi.Input<String?>? httpsEndpoint,

  /// Specifies the Azure Region which this HDInsight Spark Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `metastores` block as defined below.
  final pulumi.Input<SparkClusterMetastores?>? metastores,

  /// A `monitor` block as defined below.
  final pulumi.Input<SparkClusterMonitor?>? monitor,

  /// Specifies the name for this HDInsight Spark Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `network` block as defined below.
  final pulumi.Input<SparkClusterNetwork?>? network,

  /// A `privateLinkConfiguration` block as defined below.
  final pulumi.Input<SparkClusterPrivateLinkConfiguration?>?
  privateLinkConfiguration,

  /// Specifies the name of the Resource Group in which this HDInsight Spark Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `roles` block as defined below.
  final pulumi.Input<SparkClusterRoles?>? roles,

  /// A `securityProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<SparkClusterSecurityProfile?>? securityProfile,

  /// The SSH Connectivity Endpoint for this HDInsight Spark Cluster.
  final pulumi.Input<String?>? sshEndpoint,

  /// A `storageAccountGen2` block as defined below.
  final pulumi.Input<SparkClusterStorageAccountGen2?>? storageAccountGen2,

  /// One or more `storageAccount` block as defined below.
  final pulumi.Input<List<SparkClusterStorageAccount>?>? storageAccounts,

  /// A map of Tags which should be assigned to this HDInsight Spark Cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Tier which should be used for this HDInsight Spark Cluster. Possible values are `Standard` or `Premium`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tier,

  /// The minimal supported TLS version. Possible values are 1.0, 1.1 or 1.2. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Starting on June 30, 2020, Azure HDInsight will enforce TLS 1.2 or later versions for all HTTPS connections. For more information, see [Azure HDInsight TLS 1.2 Enforcement](https://azure.microsoft.com/en-us/updates/azure-hdinsight-tls-12-enforcement/).
  final pulumi.Input<String?>? tlsMinVersion,

  /// A list of Availability Zones which should be used for this HDInsight Spark Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterVersion': ?clusterVersion,
      'componentVersion':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterComponentVersion,
            Map<String, dynamic>
          >(componentVersion, (value) => value.toMap()),
      'computeIsolation':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterComputeIsolation,
            Map<String, dynamic>
          >(computeIsolation, (value) => value.toMap()),
      'diskEncryptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SparkClusterDiskEncryption>,
            List<Map<String, dynamic>>
          >(
            diskEncryptions,
            (value) =>
                pulumi.Input.encodeList<
                  SparkClusterDiskEncryption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionInTransitEnabled': ?encryptionInTransitEnabled,
      'extension':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterExtension,
            Map<String, dynamic>
          >(extension, (value) => value.toMap()),
      'gateway':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterGateway,
            Map<String, dynamic>
          >(gateway, (value) => value.toMap()),
      'httpsEndpoint': ?httpsEndpoint,
      'location': ?location,
      'metastores':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterMetastores,
            Map<String, dynamic>
          >(metastores, (value) => value.toMap()),
      'monitor':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterMonitor,
            Map<String, dynamic>
          >(monitor, (value) => value.toMap()),
      'name': ?name,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'privateLinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterPrivateLinkConfiguration,
            Map<String, dynamic>
          >(privateLinkConfiguration, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterRoles,
            Map<String, dynamic>
          >(roles, (value) => value.toMap()),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'sshEndpoint': ?sshEndpoint,
      'storageAccountGen2':
          ?pulumi.Input.mapOptionalInputValue<
            SparkClusterStorageAccountGen2,
            Map<String, dynamic>
          >(storageAccountGen2, (value) => value.toMap()),
      'storageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<SparkClusterStorageAccount>,
            List<Map<String, dynamic>>
          >(
            storageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  SparkClusterStorageAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tier': ?tier,
      'tlsMinVersion': ?tlsMinVersion,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterVersion: pulumi.decodeOptionalInput(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      componentVersion: pulumi.decodeOptionalObjectInput(
        map['componentVersion'],
        SparkClusterComponentVersion.fromMap,
      ),
      computeIsolation: pulumi.decodeOptionalObjectInput(
        map['computeIsolation'],
        SparkClusterComputeIsolation.fromMap,
      ),
      diskEncryptions: pulumi.decodeOptionalInput(
        map['diskEncryptions'],
        (value) =>
            pulumi.decodeObjectList(value, SparkClusterDiskEncryption.fromMap),
      ),
      encryptionInTransitEnabled: pulumi.decodeOptionalInput(
        map['encryptionInTransitEnabled'],
        pulumi.decodeBool,
      ),
      extension: pulumi.decodeOptionalObjectInput(
        map['extension'],
        SparkClusterExtension.fromMap,
      ),
      gateway: pulumi.decodeOptionalObjectInput(
        map['gateway'],
        SparkClusterGateway.fromMap,
      ),
      httpsEndpoint: pulumi.decodeOptionalInput(
        map['httpsEndpoint'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metastores: pulumi.decodeOptionalObjectInput(
        map['metastores'],
        SparkClusterMetastores.fromMap,
      ),
      monitor: pulumi.decodeOptionalObjectInput(
        map['monitor'],
        SparkClusterMonitor.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        SparkClusterNetwork.fromMap,
      ),
      privateLinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['privateLinkConfiguration'],
        SparkClusterPrivateLinkConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalObjectInput(
        map['roles'],
        SparkClusterRoles.fromMap,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        SparkClusterSecurityProfile.fromMap,
      ),
      sshEndpoint: pulumi.decodeOptionalInput(
        map['sshEndpoint'],
        pulumi.decodeString,
      ),
      storageAccountGen2: pulumi.decodeOptionalObjectInput(
        map['storageAccountGen2'],
        SparkClusterStorageAccountGen2.fromMap,
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, SparkClusterStorageAccount.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
      tlsMinVersion: pulumi.decodeOptionalInput(
        map['tlsMinVersion'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
