// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_offazure_hyperv_cluster_controller_cluster_args_doc}
/// The set of arguments for HypervClusterControllerCluster.
/// {@endtemplate}
/// {@macro pulumi_offazure_hyperv_cluster_controller_cluster_args_doc}
class const HypervClusterControllerClusterArgs({
  /// Cluster ARM name
  final pulumi.Input<String?>? clusterName,

  /// Gets or sets the FQDN/IPAddress of the Hyper-V cluster.
  final pulumi.Input<String?>? fqdn,

  /// Gets or sets list of hosts (FQDN) currently being tracked by the cluster.
  final pulumi.Input<List<String>?>? hostFqdnList,

  /// The status of the last operation.
  final pulumi.Input<dynamic>? provisioningState,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets Run as account ID of the Hyper-V cluster.
  final pulumi.Input<String?>? runAsAccountId,

  /// Site name
  required final pulumi.Input<String> siteName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': ?clusterName,
      'fqdn': ?fqdn,
      'hostFqdnList': ?hostFqdnList,
      'provisioningState': ?provisioningState,
      'resourceGroupName': resourceGroupName,
      'runAsAccountId': ?runAsAccountId,
      'siteName': siteName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeOptionalInput(
        map['clusterName'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      hostFqdnList: pulumi.decodeOptionalInput(
        map['hostFqdnList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runAsAccountId: pulumi.decodeOptionalInput(
        map['runAsAccountId'],
        pulumi.decodeString,
      ),
      siteName: pulumi.decodeInput(map['siteName'], pulumi.decodeString),
    );
  }
}
