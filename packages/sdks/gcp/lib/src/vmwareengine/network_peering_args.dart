// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_vmwareengine_network_peering_network_peering_args_doc}
/// The set of arguments for NetworkPeering.
/// {@endtemplate}
/// {@macro pulumi_vmwareengine_network_peering_network_peering_args_doc}
class const NetworkPeeringArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User-provided description for this network peering.
  final pulumi.Input<String?>? description,

  /// True if custom routes are exported to the peered network; false otherwise.
  final pulumi.Input<bool?>? exportCustomRoutes,

  /// True if all subnet routes with a public IP address range are exported; false otherwise.
  final pulumi.Input<bool?>? exportCustomRoutesWithPublicIp,

  /// True if custom routes are imported from the peered network; false otherwise.
  final pulumi.Input<bool?>? importCustomRoutes,

  /// True if custom routes are imported from the peered network; false otherwise.
  final pulumi.Input<bool?>? importCustomRoutesWithPublicIp,

  /// The ID of the Network Peering.
  final pulumi.Input<String?>? name,

  /// The relative resource name of the network to peer with a standard VMware Engine network.
  /// The provided network can be a consumer VPC network or another standard VMware Engine network.
  required final pulumi.Input<String> peerNetwork,

  /// The type of the network to peer with the VMware Engine network.
  /// Possible values are: `STANDARD`, `VMWARE_ENGINE_NETWORK`, `PRIVATE_SERVICES_ACCESS`, `NETAPP_CLOUD_VOLUMES`, `THIRD_PARTY_SERVICE`, `DELL_POWERSCALE`, `GOOGLE_CLOUD_NETAPP_VOLUMES`.
  required final pulumi.Input<String> peerNetworkType,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The relative resource name of the VMware Engine network. Specify the name in the following form:
  /// projects/{project}/locations/{location}/vmwareEngineNetworks/{vmwareEngineNetworkId} where {project}
  /// can either be a project number or a project ID.
  required final pulumi.Input<String> vmwareEngineNetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'exportCustomRoutes': ?exportCustomRoutes,
      'exportCustomRoutesWithPublicIp': ?exportCustomRoutesWithPublicIp,
      'importCustomRoutes': ?importCustomRoutes,
      'importCustomRoutesWithPublicIp': ?importCustomRoutesWithPublicIp,
      'name': ?name,
      'peerNetwork': peerNetwork,
      'peerNetworkType': peerNetworkType,
      'project': ?project,
      'vmwareEngineNetwork': vmwareEngineNetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      exportCustomRoutes: pulumi.decodeOptionalInput(
        map['exportCustomRoutes'],
        pulumi.decodeBool,
      ),
      exportCustomRoutesWithPublicIp: pulumi.decodeOptionalInput(
        map['exportCustomRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      importCustomRoutes: pulumi.decodeOptionalInput(
        map['importCustomRoutes'],
        pulumi.decodeBool,
      ),
      importCustomRoutesWithPublicIp: pulumi.decodeOptionalInput(
        map['importCustomRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      peerNetwork: pulumi.decodeInput(map['peerNetwork'], pulumi.decodeString),
      peerNetworkType: pulumi.decodeInput(
        map['peerNetworkType'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      vmwareEngineNetwork: pulumi.decodeInput(
        map['vmwareEngineNetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
