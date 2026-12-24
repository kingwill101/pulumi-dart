// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hadoop_cluster_component_version.dart';
import 'hadoop_cluster_compute_isolation.dart';
import 'hadoop_cluster_disk_encryption.dart';
import 'hadoop_cluster_extension.dart';
import 'hadoop_cluster_gateway.dart';
import 'hadoop_cluster_metastores.dart';
import 'hadoop_cluster_monitor.dart';
import 'hadoop_cluster_network.dart';
import 'hadoop_cluster_private_link_configuration.dart';
import 'hadoop_cluster_roles.dart';
import 'hadoop_cluster_security_profile.dart';
import 'hadoop_cluster_storage_account.dart';
import 'hadoop_cluster_storage_account_gen2.dart';

/// {@template pulumi_hdinsight_hadoop_cluster_hadoop_cluster_args_doc}
/// The set of arguments for HadoopCluster.
/// {@endtemplate}
/// {@macro pulumi_hdinsight_hadoop_cluster_hadoop_cluster_args_doc}
class const HadoopClusterArgs({
  /// Specifies the Version of HDInsights which should be used for this Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterVersion,

  /// A `componentVersion` block as defined below.
  required final pulumi.Input<HadoopClusterComponentVersion> componentVersion,

  /// A `computeIsolation` block as defined below.
  final pulumi.Input<HadoopClusterComputeIsolation?>? computeIsolation,

  /// One or more `diskEncryption` block as defined below.
  final pulumi.Input<List<HadoopClusterDiskEncryption>?>? diskEncryptions,

  /// An `extension` block as defined below.
  final pulumi.Input<HadoopClusterExtension?>? extension,

  /// A `gateway` block as defined below.
  required final pulumi.Input<HadoopClusterGateway> gateway,

  /// Specifies the Azure Region which this HDInsight Hadoop Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `metastores` block as defined below.
  final pulumi.Input<HadoopClusterMetastores?>? metastores,

  /// A `monitor` block as defined below.
  final pulumi.Input<HadoopClusterMonitor?>? monitor,

  /// Specifies the name for this HDInsight Hadoop Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `network` block as defined below.
  final pulumi.Input<HadoopClusterNetwork?>? network,

  /// A `privateLinkConfiguration` block as defined below.
  final pulumi.Input<HadoopClusterPrivateLinkConfiguration?>?
  privateLinkConfiguration,

  /// Specifies the name of the Resource Group in which this HDInsight Hadoop Cluster should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `roles` block as defined below.
  required final pulumi.Input<HadoopClusterRoles> roles,

  /// A `securityProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<HadoopClusterSecurityProfile?>? securityProfile,

  /// A `storageAccountGen2` block as defined below.
  final pulumi.Input<HadoopClusterStorageAccountGen2?>? storageAccountGen2,

  /// One or more `storageAccount` block as defined below.
  final pulumi.Input<List<HadoopClusterStorageAccount>?>? storageAccounts,

  /// A map of Tags which should be assigned to this HDInsight Hadoop Cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Tier which should be used for this HDInsight Hadoop Cluster. Possible values are `Standard` or `Premium`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> tier,

  /// The minimal supported TLS version. Possible values are 1.0, 1.1 or 1.2. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Starting on June 30, 2020, Azure HDInsight will enforce TLS 1.2 or later versions for all HTTPS connections. For more information, see [Azure HDInsight TLS 1.2 Enforcement](https://azure.microsoft.com/en-us/updates/azure-hdinsight-tls-12-enforcement/).
  final pulumi.Input<String?>? tlsMinVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterVersion': clusterVersion,
      'componentVersion':
          pulumi.Input.mapInputValue<
            HadoopClusterComponentVersion,
            Map<String, dynamic>
          >(componentVersion, (value) => value.toMap()),
      'computeIsolation':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterComputeIsolation,
            Map<String, dynamic>
          >(computeIsolation, (value) => value.toMap()),
      'diskEncryptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<HadoopClusterDiskEncryption>,
            List<Map<String, dynamic>>
          >(
            diskEncryptions,
            (value) =>
                pulumi.Input.encodeList<
                  HadoopClusterDiskEncryption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'extension':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterExtension,
            Map<String, dynamic>
          >(extension, (value) => value.toMap()),
      'gateway':
          pulumi.Input.mapInputValue<
            HadoopClusterGateway,
            Map<String, dynamic>
          >(gateway, (value) => value.toMap()),
      'location': ?location,
      'metastores':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterMetastores,
            Map<String, dynamic>
          >(metastores, (value) => value.toMap()),
      'monitor':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterMonitor,
            Map<String, dynamic>
          >(monitor, (value) => value.toMap()),
      'name': ?name,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'privateLinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterPrivateLinkConfiguration,
            Map<String, dynamic>
          >(privateLinkConfiguration, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'roles':
          pulumi.Input.mapInputValue<HadoopClusterRoles, Map<String, dynamic>>(
            roles,
            (value) => value.toMap(),
          ),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'storageAccountGen2':
          ?pulumi.Input.mapOptionalInputValue<
            HadoopClusterStorageAccountGen2,
            Map<String, dynamic>
          >(storageAccountGen2, (value) => value.toMap()),
      'storageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<HadoopClusterStorageAccount>,
            List<Map<String, dynamic>>
          >(
            storageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  HadoopClusterStorageAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tier': tier,
      'tlsMinVersion': ?tlsMinVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterVersion: pulumi.decodeInput(
        map['clusterVersion'],
        pulumi.decodeString,
      ),
      componentVersion: pulumi.decodeObjectInput(
        map['componentVersion'],
        HadoopClusterComponentVersion.fromMap,
      ),
      computeIsolation: pulumi.decodeOptionalObjectInput(
        map['computeIsolation'],
        HadoopClusterComputeIsolation.fromMap,
      ),
      diskEncryptions: pulumi.decodeOptionalInput(
        map['diskEncryptions'],
        (value) =>
            pulumi.decodeObjectList(value, HadoopClusterDiskEncryption.fromMap),
      ),
      extension: pulumi.decodeOptionalObjectInput(
        map['extension'],
        HadoopClusterExtension.fromMap,
      ),
      gateway: pulumi.decodeObjectInput(
        map['gateway'],
        HadoopClusterGateway.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metastores: pulumi.decodeOptionalObjectInput(
        map['metastores'],
        HadoopClusterMetastores.fromMap,
      ),
      monitor: pulumi.decodeOptionalObjectInput(
        map['monitor'],
        HadoopClusterMonitor.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        HadoopClusterNetwork.fromMap,
      ),
      privateLinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['privateLinkConfiguration'],
        HadoopClusterPrivateLinkConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeObjectInput(map['roles'], HadoopClusterRoles.fromMap),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        HadoopClusterSecurityProfile.fromMap,
      ),
      storageAccountGen2: pulumi.decodeOptionalObjectInput(
        map['storageAccountGen2'],
        HadoopClusterStorageAccountGen2.fromMap,
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, HadoopClusterStorageAccount.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
      tlsMinVersion: pulumi.decodeOptionalInput(
        map['tlsMinVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
