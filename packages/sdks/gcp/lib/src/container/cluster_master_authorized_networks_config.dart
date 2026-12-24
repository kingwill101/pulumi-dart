// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_master_authorized_networks_config_cidr_block.dart';

class const ClusterMasterAuthorizedNetworksConfig({
  /// External networks that can access the
  /// Kubernetes cluster master through HTTPS.
  final pulumi.Input<List<ClusterMasterAuthorizedNetworksConfigCidrBlock>?>?
  cidrBlocks,

  /// Whether Kubernetes master is
  /// accessible via Google Compute Engine Public IPs.
  final pulumi.Input<bool?>? gcpPublicCidrsAccessEnabled,

  /// Whether authorized networks is enforced on the private endpoint or not.
  final pulumi.Input<bool?>? privateEndpointEnforcementEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterMasterAuthorizedNetworksConfigCidrBlock>,
            List<Map<String, dynamic>>
          >(
            cidrBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterMasterAuthorizedNetworksConfigCidrBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gcpPublicCidrsAccessEnabled': ?gcpPublicCidrsAccessEnabled,
      'privateEndpointEnforcementEnabled': ?privateEndpointEnforcementEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeOptionalInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterMasterAuthorizedNetworksConfigCidrBlock.fromMap,
        ),
      ),
      gcpPublicCidrsAccessEnabled: pulumi.decodeOptionalInput(
        map['gcpPublicCidrsAccessEnabled'],
        pulumi.decodeBool,
      ),
      privateEndpointEnforcementEnabled: pulumi.decodeOptionalInput(
        map['privateEndpointEnforcementEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
