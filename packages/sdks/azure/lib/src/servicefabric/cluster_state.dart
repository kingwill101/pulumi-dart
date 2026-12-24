// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_azure_active_directory.dart';
import 'cluster_certificate.dart';
import 'cluster_certificate_common_names.dart';
import 'cluster_client_certificate_common_name.dart';
import 'cluster_client_certificate_thumbprint.dart';
import 'cluster_diagnostics_config.dart';
import 'cluster_fabric_setting.dart';
import 'cluster_node_type.dart';
import 'cluster_reverse_proxy_certificate.dart';
import 'cluster_reverse_proxy_certificate_common_names.dart';
import 'cluster_upgrade_policy.dart';

/// Input properties used for looking up and filtering Cluster resources.
class const ClusterState({
  /// A List of one or more features which should be enabled, such as `DnsService`.
  final pulumi.Input<List<String>?>? addOnFeatures,

  /// An `azureActiveDirectory` block as defined below.
  final pulumi.Input<ClusterAzureActiveDirectory?>? azureActiveDirectory,

  /// A `certificate` block as defined below. Conflicts with `certificateCommonNames`.
  final pulumi.Input<ClusterCertificate?>? certificate,

  /// A `certificateCommonNames` block as defined below. Conflicts with `certificate`.
  final pulumi.Input<ClusterCertificateCommonNames?>? certificateCommonNames,

  /// A `clientCertificateCommonName` block as defined below.
  ///
  /// &gt; **Note:** If Client Certificates are enabled then at a Certificate must be configured on the cluster.
  final pulumi.Input<List<ClusterClientCertificateCommonName>?>?
  clientCertificateCommonNames,

  /// One or more `clientCertificateThumbprint` blocks as defined below.
  final pulumi.Input<List<ClusterClientCertificateThumbprint>?>?
  clientCertificateThumbprints,

  /// Required if Upgrade Mode set to `Manual`, Specifies the Version of the Cluster Code of the cluster.
  final pulumi.Input<String?>? clusterCodeVersion,

  /// The Cluster Endpoint for this Service Fabric Cluster.
  final pulumi.Input<String?>? clusterEndpoint,

  /// A `diagnosticsConfig` block as defined below.
  final pulumi.Input<ClusterDiagnosticsConfig?>? diagnosticsConfig,

  /// One or more `fabricSettings` blocks as defined below.
  final pulumi.Input<List<ClusterFabricSetting>?>? fabricSettings,

  /// Specifies the Azure Region where the Service Fabric Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the Management Endpoint of the cluster such as `http://example.com`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managementEndpoint,

  /// The name of the Service Fabric Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `nodeType` blocks as defined below.
  final pulumi.Input<List<ClusterNodeType>?>? nodeTypes,

  /// Specifies the Reliability Level of the Cluster. Possible values include `None`, `Bronze`, `Silver`, `Gold` and `Platinum`.
  ///
  /// &gt; **Note:** The Reliability Level of the Cluster depends on the number of nodes in the Cluster: `Platinum` requires at least 9 VM's, `Gold` requires at least 7 VM's, `Silver` requires at least 5 VM's, `Bronze` requires at least 3 VM's.
  final pulumi.Input<String?>? reliabilityLevel,

  /// The name of the Resource Group in which the Service Fabric Cluster exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A `reverseProxyCertificate` block as defined below. Conflicts with `reverseProxyCertificateCommonNames`.
  final pulumi.Input<ClusterReverseProxyCertificate?>? reverseProxyCertificate,

  /// A `reverseProxyCertificateCommonNames` block as defined below. Conflicts with `reverseProxyCertificate`.
  final pulumi.Input<ClusterReverseProxyCertificateCommonNames?>?
  reverseProxyCertificateCommonNames,

  /// Specifies the logical grouping of VMs in upgrade domains. Possible values are `Hierarchical` or `Parallel`.
  final pulumi.Input<String?>? serviceFabricZonalUpgradeMode,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Upgrade Mode of the cluster. Possible values are `Automatic` or `Manual`.
  final pulumi.Input<String?>? upgradeMode,

  /// A `upgradePolicy` block as defined below.
  final pulumi.Input<ClusterUpgradePolicy?>? upgradePolicy,

  /// Specifies the Image expected for the Service Fabric Cluster, such as `Windows`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vmImage,

  /// Specifies the upgrade mode for the virtual machine scale set updates that happen in all availability zones at once. Possible values are `Hierarchical` or `Parallel`.
  final pulumi.Input<String?>? vmssZonalUpgradeMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addOnFeatures': ?addOnFeatures,
      'azureActiveDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterAzureActiveDirectory,
            Map<String, dynamic>
          >(azureActiveDirectory, (value) => value.toMap()),
      'certificate':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'certificateCommonNames':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterCertificateCommonNames,
            Map<String, dynamic>
          >(certificateCommonNames, (value) => value.toMap()),
      'clientCertificateCommonNames':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterClientCertificateCommonName>,
            List<Map<String, dynamic>>
          >(
            clientCertificateCommonNames,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClientCertificateCommonName,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientCertificateThumbprints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterClientCertificateThumbprint>,
            List<Map<String, dynamic>>
          >(
            clientCertificateThumbprints,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterClientCertificateThumbprint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clusterCodeVersion': ?clusterCodeVersion,
      'clusterEndpoint': ?clusterEndpoint,
      'diagnosticsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterDiagnosticsConfig,
            Map<String, dynamic>
          >(diagnosticsConfig, (value) => value.toMap()),
      'fabricSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterFabricSetting>,
            List<Map<String, dynamic>>
          >(
            fabricSettings,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterFabricSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'managementEndpoint': ?managementEndpoint,
      'name': ?name,
      'nodeTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterNodeType>,
            List<Map<String, dynamic>>
          >(
            nodeTypes,
            (value) =>
                pulumi.Input.encodeList<ClusterNodeType, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'reliabilityLevel': ?reliabilityLevel,
      'resourceGroupName': ?resourceGroupName,
      'reverseProxyCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterReverseProxyCertificate,
            Map<String, dynamic>
          >(reverseProxyCertificate, (value) => value.toMap()),
      'reverseProxyCertificateCommonNames':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterReverseProxyCertificateCommonNames,
            Map<String, dynamic>
          >(reverseProxyCertificateCommonNames, (value) => value.toMap()),
      'serviceFabricZonalUpgradeMode': ?serviceFabricZonalUpgradeMode,
      'tags': ?tags,
      'upgradeMode': ?upgradeMode,
      'upgradePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUpgradePolicy,
            Map<String, dynamic>
          >(upgradePolicy, (value) => value.toMap()),
      'vmImage': ?vmImage,
      'vmssZonalUpgradeMode': ?vmssZonalUpgradeMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addOnFeatures: pulumi.decodeOptionalInput(
        map['addOnFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      azureActiveDirectory: pulumi.decodeOptionalObjectInput(
        map['azureActiveDirectory'],
        ClusterAzureActiveDirectory.fromMap,
      ),
      certificate: pulumi.decodeOptionalObjectInput(
        map['certificate'],
        ClusterCertificate.fromMap,
      ),
      certificateCommonNames: pulumi.decodeOptionalObjectInput(
        map['certificateCommonNames'],
        ClusterCertificateCommonNames.fromMap,
      ),
      clientCertificateCommonNames: pulumi.decodeOptionalInput(
        map['clientCertificateCommonNames'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterClientCertificateCommonName.fromMap,
        ),
      ),
      clientCertificateThumbprints: pulumi.decodeOptionalInput(
        map['clientCertificateThumbprints'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterClientCertificateThumbprint.fromMap,
        ),
      ),
      clusterCodeVersion: pulumi.decodeOptionalInput(
        map['clusterCodeVersion'],
        pulumi.decodeString,
      ),
      clusterEndpoint: pulumi.decodeOptionalInput(
        map['clusterEndpoint'],
        pulumi.decodeString,
      ),
      diagnosticsConfig: pulumi.decodeOptionalObjectInput(
        map['diagnosticsConfig'],
        ClusterDiagnosticsConfig.fromMap,
      ),
      fabricSettings: pulumi.decodeOptionalInput(
        map['fabricSettings'],
        (value) => pulumi.decodeObjectList(value, ClusterFabricSetting.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managementEndpoint: pulumi.decodeOptionalInput(
        map['managementEndpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeTypes: pulumi.decodeOptionalInput(
        map['nodeTypes'],
        (value) => pulumi.decodeObjectList(value, ClusterNodeType.fromMap),
      ),
      reliabilityLevel: pulumi.decodeOptionalInput(
        map['reliabilityLevel'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      reverseProxyCertificate: pulumi.decodeOptionalObjectInput(
        map['reverseProxyCertificate'],
        ClusterReverseProxyCertificate.fromMap,
      ),
      reverseProxyCertificateCommonNames: pulumi.decodeOptionalObjectInput(
        map['reverseProxyCertificateCommonNames'],
        ClusterReverseProxyCertificateCommonNames.fromMap,
      ),
      serviceFabricZonalUpgradeMode: pulumi.decodeOptionalInput(
        map['serviceFabricZonalUpgradeMode'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradeMode: pulumi.decodeOptionalInput(
        map['upgradeMode'],
        pulumi.decodeString,
      ),
      upgradePolicy: pulumi.decodeOptionalObjectInput(
        map['upgradePolicy'],
        ClusterUpgradePolicy.fromMap,
      ),
      vmImage: pulumi.decodeOptionalInput(map['vmImage'], pulumi.decodeString),
      vmssZonalUpgradeMode: pulumi.decodeOptionalInput(
        map['vmssZonalUpgradeMode'],
        pulumi.decodeString,
      ),
    );
  }
}
