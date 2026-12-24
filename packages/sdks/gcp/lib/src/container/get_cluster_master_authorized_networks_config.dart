// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_master_authorized_networks_config_cidr_block.dart';

class const GetClusterMasterAuthorizedNetworksConfig({
  /// External networks that can access the Kubernetes cluster master through HTTPS.
  required final pulumi.Input<
    List<GetClusterMasterAuthorizedNetworksConfigCidrBlock>
  >
  cidrBlocks,

  /// Whether Kubernetes master is accessible via Google Compute Engine Public IPs.
  required final pulumi.Input<bool> gcpPublicCidrsAccessEnabled,

  /// Whether authorized networks is enforced on the private endpoint or not. Defaults to false.
  required final pulumi.Input<bool> privateEndpointEnforcementEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks':
          pulumi.Input.mapInputValue<
            List<GetClusterMasterAuthorizedNetworksConfigCidrBlock>,
            List<Map<String, dynamic>>
          >(
            cidrBlocks,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterMasterAuthorizedNetworksConfigCidrBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gcpPublicCidrsAccessEnabled': gcpPublicCidrsAccessEnabled,
      'privateEndpointEnforcementEnabled': privateEndpointEnforcementEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterMasterAuthorizedNetworksConfigCidrBlock.fromMap,
        ),
      ),
      gcpPublicCidrsAccessEnabled: pulumi.decodeInput(
        map['gcpPublicCidrsAccessEnabled'],
        pulumi.decodeBool,
      ),
      privateEndpointEnforcementEnabled: pulumi.decodeInput(
        map['privateEndpointEnforcementEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
