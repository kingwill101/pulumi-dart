// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_cluster_component_version.dart';
import 'kafka_cluster_compute_isolation.dart';
import 'kafka_cluster_disk_encryption.dart';
import 'kafka_cluster_extension.dart';
import 'kafka_cluster_gateway.dart';
import 'kafka_cluster_metastores.dart';
import 'kafka_cluster_monitor.dart';
import 'kafka_cluster_network.dart';
import 'kafka_cluster_private_link_configuration.dart';
import 'kafka_cluster_rest_proxy.dart';
import 'kafka_cluster_roles.dart';
import 'kafka_cluster_security_profile.dart';
import 'kafka_cluster_storage_account.dart';
import 'kafka_cluster_storage_account_gen2.dart';

/// Input properties used for looking up and filtering KafkaCluster resources.
class const KafkaClusterState({
  /// Specifies the Version of HDInsights which should be used for this Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? clusterVersion,

  /// A `componentVersion` block as defined below.
  final pulumi.Input<KafkaClusterComponentVersion?>? componentVersion,

  /// A `computeIsolation` block as defined below.
  final pulumi.Input<KafkaClusterComputeIsolation?>? computeIsolation,

  /// One or more `diskEncryption` block as defined below.
  ///
  /// &gt; **Note:** Starting on June 30, 2020, Azure HDInsight will enforce TLS 1.2 or later versions for all HTTPS connections. For more information, see [Azure HDInsight TLS 1.2 Enforcement](https://azure.microsoft.com/en-us/updates/azure-hdinsight-tls-12-enforcement/).
  final pulumi.Input<List<KafkaClusterDiskEncryption>?>? diskEncryptions,

  /// Whether encryption in transit is enabled for this HDInsight Kafka Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? encryptionInTransitEnabled,

  /// An `extension` block as defined below.
  final pulumi.Input<KafkaClusterExtension?>? extension,

  /// A `gateway` block as defined below.
  final pulumi.Input<KafkaClusterGateway?>? gateway,

  /// The HTTPS Connectivity Endpoint for this HDInsight Kafka Cluster.
  final pulumi.Input<String?>? httpsEndpoint,

  /// The Kafka Rest Proxy Endpoint for this HDInsight Kafka Cluster.
  final pulumi.Input<String?>? kafkaRestProxyEndpoint,

  /// Specifies the Azure Region which this HDInsight Kafka Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `metastores` block as defined below.
  final pulumi.Input<KafkaClusterMetastores?>? metastores,

  /// A `monitor` block as defined below.
  final pulumi.Input<KafkaClusterMonitor?>? monitor,

  /// Specifies the name for this HDInsight Kafka Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A `network` block as defined below.
  final pulumi.Input<KafkaClusterNetwork?>? network,

  /// A `privateLinkConfiguration` block as defined below.
  final pulumi.Input<KafkaClusterPrivateLinkConfiguration?>?
  privateLinkConfiguration,

  /// Specifies the name of the Resource Group in which this HDInsight Kafka Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `restProxy` block as defined below.
  final pulumi.Input<KafkaClusterRestProxy?>? restProxy,

  /// A `roles` block as defined below.
  final pulumi.Input<KafkaClusterRoles?>? roles,

  /// A `securityProfile` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<KafkaClusterSecurityProfile?>? securityProfile,

  /// The SSH Connectivity Endpoint for this HDInsight Kafka Cluster.
  final pulumi.Input<String?>? sshEndpoint,

  /// A `storageAccountGen2` block as defined below.
  final pulumi.Input<KafkaClusterStorageAccountGen2?>? storageAccountGen2,

  /// One or more `storageAccount` block as defined below.
  final pulumi.Input<List<KafkaClusterStorageAccount>?>? storageAccounts,

  /// A map of Tags which should be assigned to this HDInsight Kafka Cluster.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Tier which should be used for this HDInsight Kafka Cluster. Possible values are `Standard` or `Premium`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tier,

  /// The minimal supported TLS version. Possible values are `1.0`, `1.1` or `1.2`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? tlsMinVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterVersion': ?clusterVersion,
      'componentVersion':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterComponentVersion,
            Map<String, dynamic>
          >(componentVersion, (value) => value.toMap()),
      'computeIsolation':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterComputeIsolation,
            Map<String, dynamic>
          >(computeIsolation, (value) => value.toMap()),
      'diskEncryptions':
          ?pulumi.Input.mapOptionalInputValue<
            List<KafkaClusterDiskEncryption>,
            List<Map<String, dynamic>>
          >(
            diskEncryptions,
            (value) =>
                pulumi.Input.encodeList<
                  KafkaClusterDiskEncryption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'encryptionInTransitEnabled': ?encryptionInTransitEnabled,
      'extension':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterExtension,
            Map<String, dynamic>
          >(extension, (value) => value.toMap()),
      'gateway':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterGateway,
            Map<String, dynamic>
          >(gateway, (value) => value.toMap()),
      'httpsEndpoint': ?httpsEndpoint,
      'kafkaRestProxyEndpoint': ?kafkaRestProxyEndpoint,
      'location': ?location,
      'metastores':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterMetastores,
            Map<String, dynamic>
          >(metastores, (value) => value.toMap()),
      'monitor':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterMonitor,
            Map<String, dynamic>
          >(monitor, (value) => value.toMap()),
      'name': ?name,
      'network':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterNetwork,
            Map<String, dynamic>
          >(network, (value) => value.toMap()),
      'privateLinkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterPrivateLinkConfiguration,
            Map<String, dynamic>
          >(privateLinkConfiguration, (value) => value.toMap()),
      'resourceGroupName': ?resourceGroupName,
      'restProxy':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterRestProxy,
            Map<String, dynamic>
          >(restProxy, (value) => value.toMap()),
      'roles':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterRoles,
            Map<String, dynamic>
          >(roles, (value) => value.toMap()),
      'securityProfile':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterSecurityProfile,
            Map<String, dynamic>
          >(securityProfile, (value) => value.toMap()),
      'sshEndpoint': ?sshEndpoint,
      'storageAccountGen2':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaClusterStorageAccountGen2,
            Map<String, dynamic>
          >(storageAccountGen2, (value) => value.toMap()),
      'storageAccounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<KafkaClusterStorageAccount>,
            List<Map<String, dynamic>>
          >(
            storageAccounts,
            (value) =>
                pulumi.Input.encodeList<
                  KafkaClusterStorageAccount,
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
        KafkaClusterComponentVersion.fromMap,
      ),
      computeIsolation: pulumi.decodeOptionalObjectInput(
        map['computeIsolation'],
        KafkaClusterComputeIsolation.fromMap,
      ),
      diskEncryptions: pulumi.decodeOptionalInput(
        map['diskEncryptions'],
        (value) =>
            pulumi.decodeObjectList(value, KafkaClusterDiskEncryption.fromMap),
      ),
      encryptionInTransitEnabled: pulumi.decodeOptionalInput(
        map['encryptionInTransitEnabled'],
        pulumi.decodeBool,
      ),
      extension: pulumi.decodeOptionalObjectInput(
        map['extension'],
        KafkaClusterExtension.fromMap,
      ),
      gateway: pulumi.decodeOptionalObjectInput(
        map['gateway'],
        KafkaClusterGateway.fromMap,
      ),
      httpsEndpoint: pulumi.decodeOptionalInput(
        map['httpsEndpoint'],
        pulumi.decodeString,
      ),
      kafkaRestProxyEndpoint: pulumi.decodeOptionalInput(
        map['kafkaRestProxyEndpoint'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      metastores: pulumi.decodeOptionalObjectInput(
        map['metastores'],
        KafkaClusterMetastores.fromMap,
      ),
      monitor: pulumi.decodeOptionalObjectInput(
        map['monitor'],
        KafkaClusterMonitor.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalObjectInput(
        map['network'],
        KafkaClusterNetwork.fromMap,
      ),
      privateLinkConfiguration: pulumi.decodeOptionalObjectInput(
        map['privateLinkConfiguration'],
        KafkaClusterPrivateLinkConfiguration.fromMap,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restProxy: pulumi.decodeOptionalObjectInput(
        map['restProxy'],
        KafkaClusterRestProxy.fromMap,
      ),
      roles: pulumi.decodeOptionalObjectInput(
        map['roles'],
        KafkaClusterRoles.fromMap,
      ),
      securityProfile: pulumi.decodeOptionalObjectInput(
        map['securityProfile'],
        KafkaClusterSecurityProfile.fromMap,
      ),
      sshEndpoint: pulumi.decodeOptionalInput(
        map['sshEndpoint'],
        pulumi.decodeString,
      ),
      storageAccountGen2: pulumi.decodeOptionalObjectInput(
        map['storageAccountGen2'],
        KafkaClusterStorageAccountGen2.fromMap,
      ),
      storageAccounts: pulumi.decodeOptionalInput(
        map['storageAccounts'],
        (value) =>
            pulumi.decodeObjectList(value, KafkaClusterStorageAccount.fromMap),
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
