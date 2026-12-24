// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Access profile for managed cluster API server.
class const ManagedClusterAPIServerAccessProfileResponse({
  /// The IP ranges authorized to access the Kubernetes API server. IP ranges are specified in CIDR format, e.g. 137.117.106.88/29. This feature is not compatible with clusters that use Public IP Per Node, or clusters that are using a Basic Load Balancer. For more information see [API server authorized IP ranges](https://docs.microsoft.com/azure/aks/api-server-authorized-ip-ranges).
  final pulumi.Input<List<String>?>? authorizedIPRanges,

  /// Whether to disable run command for the cluster or not.
  final pulumi.Input<bool?>? disableRunCommand,

  /// Whether to create the cluster as a private cluster or not. For more details, see [Creating a private AKS cluster](https://docs.microsoft.com/azure/aks/private-clusters).
  final pulumi.Input<bool?>? enablePrivateCluster,

  /// Whether to create additional public FQDN for private cluster or not.
  final pulumi.Input<bool?>? enablePrivateClusterPublicFQDN,

  /// Whether to enable apiserver vnet integration for the cluster or not. See aka.ms/AksVnetIntegration for more details.
  final pulumi.Input<bool?>? enableVnetIntegration,

  /// The private DNS zone mode for the cluster. The default is System. For more details see [configure private DNS zone](https://docs.microsoft.com/azure/aks/private-clusters#configure-private-dns-zone). Allowed values are 'system' and 'none'.
  final pulumi.Input<String?>? privateDNSZone,

  /// The subnet to be used when apiserver vnet integration is enabled. It is required when creating a new cluster with BYO Vnet, or when updating an existing cluster to enable apiserver vnet integration.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizedIPRanges': ?authorizedIPRanges,
      'disableRunCommand': ?disableRunCommand,
      'enablePrivateCluster': ?enablePrivateCluster,
      'enablePrivateClusterPublicFQDN': ?enablePrivateClusterPublicFQDN,
      'enableVnetIntegration': ?enableVnetIntegration,
      'privateDNSZone': ?privateDNSZone,
      'subnetId': ?subnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizedIPRanges: pulumi.decodeOptionalInput(
        map['authorizedIPRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disableRunCommand: pulumi.decodeOptionalInput(
        map['disableRunCommand'],
        pulumi.decodeBool,
      ),
      enablePrivateCluster: pulumi.decodeOptionalInput(
        map['enablePrivateCluster'],
        pulumi.decodeBool,
      ),
      enablePrivateClusterPublicFQDN: pulumi.decodeOptionalInput(
        map['enablePrivateClusterPublicFQDN'],
        pulumi.decodeBool,
      ),
      enableVnetIntegration: pulumi.decodeOptionalInput(
        map['enableVnetIntegration'],
        pulumi.decodeBool,
      ),
      privateDNSZone: pulumi.decodeOptionalInput(
        map['privateDNSZone'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
