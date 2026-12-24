// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interactive_query_cluster_component_version.dart';
import 'interactive_query_cluster_compute_isolation.dart';
import 'interactive_query_cluster_disk_encryption.dart';
import 'interactive_query_cluster_extension.dart';
import 'interactive_query_cluster_gateway.dart';
import 'interactive_query_cluster_metastores.dart';
import 'interactive_query_cluster_monitor.dart';
import 'interactive_query_cluster_network.dart';
import 'interactive_query_cluster_private_link_configuration.dart';
import 'interactive_query_cluster_roles.dart';
import 'interactive_query_cluster_security_profile.dart';
import 'interactive_query_cluster_storage_account.dart';
import 'interactive_query_cluster_storage_account_gen2.dart';

/// Input properties used for looking up and filtering InteractiveQueryCluster resources.
class const InteractiveQueryClusterState({
  /// Specifies the Version of HDInsights which should be used for this Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? clusterVersion,

  /// A `componentVersion` block as defined below.
  final pulumi.Input<InteractiveQueryClusterComponentVersion?>?
  componentVersion,

  /// A `computeIsolation` block as defined below.
  final pulumi.Input<InteractiveQueryClusterComputeIsolation?>?
  computeIsolation,

  /// A `diskEncryption` block as defined below.
  final pulumi.Input<List<InteractiveQueryClusterDiskEncryption>?>?
  diskEncryptions,

  /// Whether encryption in transit is enabled for this Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? encryptionInTransitEnabled,

  /// An `extension` block as defined below.
  final pulumi.Input<InteractiveQueryClusterExtension?>? extension,

  /// A `gateway` block as defined below.
  final pulumi.Input<InteractiveQueryClusterGateway?>? gateway,

  /// The HTTPS Connectivity Endpoint for this HDInsight Interactive Query Cluster.
  final pulumi.Input<String?>? httpsEndpoint,

  /// Specifies the Azure Region which this HDInsight Interactive Query Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `metastores` block as defined below.
  final pulumi.Input<InteractiveQueryClusterMetastores?>? metastores,

  /// A `monitor` block as defined below.
  final pulumi.Input<InteractiveQueryClusterMonitor?>? monitor,

  /// Specifies the name for this HDInsight Interactive Query Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `network` block as defined below.
  final pulumi.Input<InteractiveQueryClusterNetwork?>? network,

  /// A `privateLinkConfiguration` block as defined below.
  final pulumi.Input<InteractiveQueryClusterPrivateLinkConfiguration?>?
  privateLinkConfiguration,

  /// Specifies the name of the Resource Group in which this HDInsight Interactive Query Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `roles` block as defined below.
  final pulumi.Input<InteractiveQueryClusterRoles?>? roles,

  /// A `securityProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<InteractiveQueryClusterSecurityProfile?>? securityProfile,

  /// The SSH Connectivity Endpoint for this HDInsight Interactive Query Cluster.
  final pulumi.Input<String?>? sshEndpoint,

  /// A `storageAccountGen2` block as defined below.
  final pulumi.Input<InteractiveQueryClusterStorageAccountGen2?>?
  storageAccountGen2,

  /// One or more `storageAccount` block as defined below.
  final pulumi.Input<List<InteractiveQueryClusterStorageAccount>?>?
  storageAccounts,

  /// A map of Tags which should be assigned to this HDInsight Interactive Query Cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Tier which should be used for this HDInsight Interactive Query Cluster. Possible values are `Standard` or `Premium`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tier,

  /// The minimal supported TLS version. Possible values are 1.0, 1.1 or 1.2. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Starting on June 30, 2020, Azure HDInsight will enforce TLS 1.2 or later versions for all HTTPS connections. For more information, see [Azure HDInsight TLS 1.2 Enforcement](https://azure.microsoft.com/en-us/updates/azure-hdinsight-tls-12-enforcement/).
  final pulumi.Input<String?>? tlsMinVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterVersion': ?clusterVersion,
      'componentVersion':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterComponentVersion,
            Map<String, dynamic>
          >(componentVersion, (value) => value.toMap()),
      'computeIsolation':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterComputeIsolation,
            Map<String, dynamic>
          >(computeIsolation, (value) => value.toMap()),
      'diskEncryptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<InteractiveQueryClusterDiskEncryption>,
            List<Map<String, dynamic>>
          >(
            diskEncryptions,
            (value) =>
                pulumi.Input.encodeList<
                  InteractiveQueryClusterDiskEncryption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionInTransitEnabled': ?encryptionInTransitEnabled,
      'extension':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterExtension,
            Map<String, dynamic>
          >(extension, (value) => value.toMap()),
      'gateway':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterGateway,
            Map<String, dynamic>
          >(gateway, (value) => value.toMap()),
      'httpsEndpoint': ?httpsEndpoint,
      'location': ?location,
      'metastores':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterMetastores,
            Map<String, dynamic>
          >(metastores, (value) => value.toMap()),
      'monitor':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterMonitor,
            Map<String, dynamic>
          >(monitor, (value) => value.toMap()),
      'name': ?name,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'privateLinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterPrivateLinkConfiguration,
            Map<String, dynamic>
          >(privateLinkConfiguration, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterRoles,
            Map<String, dynamic>
          >(roles, (value) => value.toMap()),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'sshEndpoint': ?sshEndpoint,
      'storageAccountGen2':
          ?pulumi.Input.mapOptionalInputValue<
            InteractiveQueryClusterStorageAccountGen2,
            Map<String, dynamic>
          >(storageAccountGen2, (value) => value.toMap()),
      'storageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<InteractiveQueryClusterStorageAccount>,
            List<Map<String, dynamic>>
          >(
            storageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  InteractiveQueryClusterStorageAccount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tier': ?tier,
      'tlsMinVersion': ?tlsMinVersion,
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
        InteractiveQueryClusterComponentVersion.fromMap,
      ),
      computeIsolation: pulumi.decodeOptionalObjectInput(
        map['computeIsolation'],
        InteractiveQueryClusterComputeIsolation.fromMap,
      ),
      diskEncryptions: pulumi.decodeOptionalInput(
        map['diskEncryptions'],
        (value) => pulumi.decodeObjectList(
          value,
          InteractiveQueryClusterDiskEncryption.fromMap,
        ),
      ),
      encryptionInTransitEnabled: pulumi.decodeOptionalInput(
        map['encryptionInTransitEnabled'],
        pulumi.decodeBool,
      ),
      extension: pulumi.decodeOptionalObjectInput(
        map['extension'],
        InteractiveQueryClusterExtension.fromMap,
      ),
      gateway: pulumi.decodeOptionalObjectInput(
        map['gateway'],
        InteractiveQueryClusterGateway.fromMap,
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
        InteractiveQueryClusterMetastores.fromMap,
      ),
      monitor: pulumi.decodeOptionalObjectInput(
        map['monitor'],
        InteractiveQueryClusterMonitor.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        InteractiveQueryClusterNetwork.fromMap,
      ),
      privateLinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['privateLinkConfiguration'],
        InteractiveQueryClusterPrivateLinkConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      roles: pulumi.decodeOptionalObjectInput(
        map['roles'],
        InteractiveQueryClusterRoles.fromMap,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        InteractiveQueryClusterSecurityProfile.fromMap,
      ),
      sshEndpoint: pulumi.decodeOptionalInput(
        map['sshEndpoint'],
        pulumi.decodeString,
      ),
      storageAccountGen2: pulumi.decodeOptionalObjectInput(
        map['storageAccountGen2'],
        InteractiveQueryClusterStorageAccountGen2.fromMap,
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) => pulumi.decodeObjectList(
          value,
          InteractiveQueryClusterStorageAccount.fromMap,
        ),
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
    );
  }
}
