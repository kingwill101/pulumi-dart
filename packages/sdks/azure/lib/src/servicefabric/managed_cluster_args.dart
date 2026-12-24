// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_cluster_authentication.dart';
import 'managed_cluster_custom_fabric_setting.dart';
import 'managed_cluster_lb_rule.dart';
import 'managed_cluster_node_type.dart';

/// {@template pulumi_servicefabric_managed_cluster_managed_cluster_args_doc}
/// The set of arguments for ManagedCluster.
/// {@endtemplate}
/// {@macro pulumi_servicefabric_managed_cluster_managed_cluster_args_doc}
class const ManagedClusterArgs({
  /// Controls how connections to the cluster are authenticated. A `authentication` block as defined below.
  final pulumi.Input<ManagedClusterAuthentication?>? authentication,

  /// If true, backup service is enabled.
  final pulumi.Input<bool?>? backupServiceEnabled,

  /// Port to use when connecting to the cluster.
  required final pulumi.Input<int> clientConnectionPort,

  /// One or more `customFabricSetting` blocks as defined below.
  final pulumi.Input<List<ManagedClusterCustomFabricSetting>?>?
  customFabricSettings,

  /// Hostname for the cluster. If unset the cluster's name will be used..
  final pulumi.Input<String?>? dnsName,

  /// If true, DNS service is enabled.
  final pulumi.Input<bool?>? dnsServiceEnabled,

  /// Port that should be used by the Service Fabric Explorer to visualize applications and cluster status.
  required final pulumi.Input<int> httpGatewayPort,

  /// One or more `lbRule` blocks as defined below.
  required final pulumi.Input<List<ManagedClusterLbRule>> lbRules,

  /// The Azure Region where the Resource Group should exist. Changing this forces a new Resource Group to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Resource Group. Changing this forces a new Resource Group to be created.
  final pulumi.Input<String?>? name,

  /// One or more `nodeType` blocks as defined below.
  final pulumi.Input<List<ManagedClusterNodeType>?>? nodeTypes,

  /// Administrator password for the VMs that will be created as part of this cluster.
  final pulumi.Input<String?>? password,

  /// The name of the Resource Group where the Resource Group should exist. Changing this forces a new Resource Group to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// SKU for this cluster. Changing this forces a new resource to be created. Default is `Basic`, allowed values are either `Basic` or `Standard`.
  final pulumi.Input<String?>? sku,

  /// The resource ID of the Subnet. Changing this forces a new Resource Group to be created.
  final pulumi.Input<String?>? subnetId,

  /// A mapping of tags which should be assigned to the Resource Group.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Upgrade wave for the fabric runtime. Default is `Wave0`, allowed value must be one of `Wave0`, `Wave1`, or `Wave2`.
  final pulumi.Input<String?>? upgradeWave,

  /// Administrator password for the VMs that will be created as part of this cluster.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedClusterAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'backupServiceEnabled': ?backupServiceEnabled,
      'clientConnectionPort': clientConnectionPort,
      'customFabricSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedClusterCustomFabricSetting>,
            List<Map<String, dynamic>>
          >(
            customFabricSettings,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedClusterCustomFabricSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dnsName': ?dnsName,
      'dnsServiceEnabled': ?dnsServiceEnabled,
      'httpGatewayPort': httpGatewayPort,
      'lbRules':
          pulumi.Input.mapInputValue<
            List<ManagedClusterLbRule>,
            List<Map<String, dynamic>>
          >(
            lbRules,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedClusterLbRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'nodeTypes':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedClusterNodeType>,
            List<Map<String, dynamic>>
          >(
            nodeTypes,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedClusterNodeType,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'password': ?password,
      'resourceGroupName': resourceGroupName,
      'sku': ?sku,
      'subnetId': ?subnetId,
      'tags': ?tags,
      'upgradeWave': ?upgradeWave,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        ManagedClusterAuthentication.fromMap,
      ),
      backupServiceEnabled: pulumi.decodeOptionalInput(
        map['backupServiceEnabled'],
        pulumi.decodeBool,
      ),
      clientConnectionPort: pulumi.decodeInput(
        map['clientConnectionPort'],
        pulumi.decodeInt,
      ),
      customFabricSettings: pulumi.decodeOptionalInput(
        map['customFabricSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedClusterCustomFabricSetting.fromMap,
        ),
      ),
      dnsName: pulumi.decodeOptionalInput(map['dnsName'], pulumi.decodeString),
      dnsServiceEnabled: pulumi.decodeOptionalInput(
        map['dnsServiceEnabled'],
        pulumi.decodeBool,
      ),
      httpGatewayPort: pulumi.decodeInput(
        map['httpGatewayPort'],
        pulumi.decodeInt,
      ),
      lbRules: pulumi.decodeInput(
        map['lbRules'],
        (value) => pulumi.decodeObjectList(value, ManagedClusterLbRule.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeTypes: pulumi.decodeOptionalInput(
        map['nodeTypes'],
        (value) =>
            pulumi.decodeObjectList(value, ManagedClusterNodeType.fromMap),
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      upgradeWave: pulumi.decodeOptionalInput(
        map['upgradeWave'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
