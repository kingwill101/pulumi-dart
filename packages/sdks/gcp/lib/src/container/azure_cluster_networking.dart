// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureClusterNetworking({
  /// The IP address range of the pods in this cluster, in CIDR notation (e.g. `10.96.0.0/14`). All pods in the cluster get assigned a unique RFC1918 IPv4 address from these ranges. Only a single range is supported. This field cannot be changed after creation.
  required final pulumi.Input<List<String>> podAddressCidrBlocks,

  /// The IP address range for services in this cluster, in CIDR notation (e.g. `10.96.0.0/14`). All services in the cluster get assigned a unique RFC1918 IPv4 address from these ranges. Only a single range is supported. This field cannot be changed after creating a cluster.
  required final pulumi.Input<List<String>> serviceAddressCidrBlocks,

  /// The Azure Resource Manager (ARM) ID of the VNet associated with your cluster. All components in the cluster (i.e. control plane and node pools) run on a single VNet. Example: `/subscriptions/*/resourceGroups/*/providers/Microsoft.Network/virtualNetworks/*` This field cannot be changed after creation.
  ///
  /// - - -
  required final pulumi.Input<String> virtualNetworkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'podAddressCidrBlocks': podAddressCidrBlocks,
      'serviceAddressCidrBlocks': serviceAddressCidrBlocks,
      'virtualNetworkId': virtualNetworkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      podAddressCidrBlocks: pulumi.decodeInput(
        map['podAddressCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAddressCidrBlocks: pulumi.decodeInput(
        map['serviceAddressCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      virtualNetworkId: pulumi.decodeInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
    );
  }
}
