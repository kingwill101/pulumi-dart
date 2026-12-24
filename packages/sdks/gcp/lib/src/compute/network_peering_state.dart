// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkPeering resources.
class const NetworkPeeringState({
  /// (Optional) Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether to export the custom routes to the peer network. Defaults to `false`.
  final pulumi.Input<bool?>? exportCustomRoutes,

  /// Whether subnet routes with public IP range are exported. The default value is true, all subnet routes are exported. The IPv4 special-use ranges (https://en.wikipedia.org/wiki/IPv4#Special_addresses) are always exported to peers and are not controlled by this field.
  final pulumi.Input<bool?>? exportSubnetRoutesWithPublicIp,

  /// Whether to import the custom routes from the peer network. Defaults to `false`.
  final pulumi.Input<bool?>? importCustomRoutes,

  /// Whether subnet routes with public IP range are imported. The default value is false. The IPv4 special-use ranges (https://en.wikipedia.org/wiki/IPv4#Special_addresses) are always imported from peers and are not controlled by this field.
  final pulumi.Input<bool?>? importSubnetRoutesWithPublicIp,

  /// Name of the peering.
  final pulumi.Input<String?>? name,

  /// The primary network of the peering.
  final pulumi.Input<String?>? network,

  /// The peer network in the peering. The peer network
  /// may belong to a different project.
  final pulumi.Input<String?>? peerNetwork,

  /// Which IP version(s) of traffic and routes are allowed to be imported or exported between peer networks. The default value is IPV4_ONLY. Possible values: ["IPV4_ONLY", "IPV4_IPV6"].
  final pulumi.Input<String?>? stackType,

  /// State for the peering, either `ACTIVE` or `INACTIVE`. The peering is
  /// `ACTIVE` when there's a matching configuration in the peer network.
  final pulumi.Input<String?>? state,

  /// Details about the current state of the peering.
  final pulumi.Input<String?>? stateDetails,

  /// The update strategy determines the semantics for updates and deletes to the peering connection configuration. The default value is INDEPENDENT. Possible values: ["INDEPENDENT", "CONSENSUS"]
  final pulumi.Input<String?>? updateStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'exportCustomRoutes': ?exportCustomRoutes,
      'exportSubnetRoutesWithPublicIp': ?exportSubnetRoutesWithPublicIp,
      'importCustomRoutes': ?importCustomRoutes,
      'importSubnetRoutesWithPublicIp': ?importSubnetRoutesWithPublicIp,
      'name': ?name,
      'network': ?network,
      'peerNetwork': ?peerNetwork,
      'stackType': ?stackType,
      'state': ?state,
      'stateDetails': ?stateDetails,
      'updateStrategy': ?updateStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      exportCustomRoutes: pulumi.decodeOptionalInput(
        map['exportCustomRoutes'],
        pulumi.decodeBool,
      ),
      exportSubnetRoutesWithPublicIp: pulumi.decodeOptionalInput(
        map['exportSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      importCustomRoutes: pulumi.decodeOptionalInput(
        map['importCustomRoutes'],
        pulumi.decodeBool,
      ),
      importSubnetRoutesWithPublicIp: pulumi.decodeOptionalInput(
        map['importSubnetRoutesWithPublicIp'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      peerNetwork: pulumi.decodeOptionalInput(
        map['peerNetwork'],
        pulumi.decodeString,
      ),
      stackType: pulumi.decodeOptionalInput(
        map['stackType'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateDetails: pulumi.decodeOptionalInput(
        map['stateDetails'],
        pulumi.decodeString,
      ),
      updateStrategy: pulumi.decodeOptionalInput(
        map['updateStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
