// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_router_status_best_routes_for_router_as_path.dart';
import 'get_router_status_best_routes_for_router_param.dart';
import 'get_router_status_best_routes_for_router_warning.dart';

class const GetRouterStatusBestRoutesForRouter({
  required final pulumi.Input<List<GetRouterStatusBestRoutesForRouterAsPath>>
  asPaths,

  /// Creation timestamp in RFC3339 text format.
  required final pulumi.Input<String> creationTimestamp,

  /// Whether Terraform will be prevented from destroying the instance. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'terraform apply' would delete the instance,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  required final pulumi.Input<String> deletionPolicy,

  /// An optional description of this resource. Provide this property
  /// when you create the resource.
  required final pulumi.Input<String> description,

  /// The destination range of outgoing packets that this route applies to.
  /// Only IPv4 is supported.
  required final pulumi.Input<String> destRange,

  /// The name of the router.
  required final pulumi.Input<String> name,

  /// The network name or resource link to the parent
  /// network of this subnetwork.
  required final pulumi.Input<String> network,

  /// URL to a gateway that should handle matching packets.
  /// Currently, you can only specify the internet gateway, using a full or
  /// partial valid URL:
  /// * 'https://www.googleapis.com/compute/v1/projects/project/global/gateways/default-internet-gateway'
  /// * 'projects/project/global/gateways/default-internet-gateway'
  /// * 'global/gateways/default-internet-gateway'
  /// * The string 'default-internet-gateway'.
  required final pulumi.Input<String> nextHopGateway,

  /// The hub network that should handle matching packets, which should conform to RFC1035.
  required final pulumi.Input<String> nextHopHub,

  /// The IP address or URL to a forwarding rule of type
  /// loadBalancingScheme=INTERNAL that should handle matching
  /// packets.
  ///
  /// With the GA provider you can only specify the forwarding
  /// rule as a partial or full URL. For example, the following
  /// are all valid values:
  /// * 10.128.0.56
  /// * https://www.googleapis.com/compute/v1/projects/project/regions/region/forwardingRules/forwardingRule
  /// * regions/region/forwardingRules/forwardingRule
  ///
  /// When the beta provider, you can also specify the IP address
  /// of a forwarding rule from the same VPC or any peered VPC.
  ///
  /// Note that this can only be used when the destinationRange is
  /// a public (non-RFC 1918) IP CIDR range.
  required final pulumi.Input<String> nextHopIlb,

  /// URL to an instance that should handle matching packets.
  /// You can specify this as a full or partial URL. For example:
  /// * 'https://www.googleapis.com/compute/v1/projects/project/zones/zone/instances/instance'
  /// * 'projects/project/zones/zone/instances/instance'
  /// * 'zones/zone/instances/instance'
  /// * Just the instance name, with the zone in 'next_hop_instance_zone'.
  required final pulumi.Input<String> nextHopInstance,

  /// The zone of the instance specified in next_hop_instance. Omit if nextHopInstance is specified as a URL.
  required final pulumi.Input<String> nextHopInstanceZone,

  /// Internal fixed region-to-region cost that Google Cloud calculates based on factors such as network performance, distance, and available bandwidth between regions.
  required final pulumi.Input<String> nextHopInterRegionCost,

  /// Network IP address of an instance that should handle matching packets.
  required final pulumi.Input<String> nextHopIp,

  /// Multi-Exit Discriminator, a BGP route metric that indicates the desirability of a particular route in a network.
  required final pulumi.Input<String> nextHopMed,

  /// URL to a Network that should handle matching packets.
  required final pulumi.Input<String> nextHopNetwork,

  /// Indicates the origin of the route. Can be IGP (Interior Gateway Protocol), EGP (Exterior Gateway Protocol), or INCOMPLETE.
  required final pulumi.Input<String> nextHopOrigin,

  /// The network peering name that should handle matching packets, which should conform to RFC1035.
  required final pulumi.Input<String> nextHopPeering,

  /// URL to a VpnTunnel that should handle matching packets.
  required final pulumi.Input<String> nextHopVpnTunnel,

  /// Additional params passed with the request, but not persisted as part of resource payload
  required final pulumi.Input<List<GetRouterStatusBestRoutesForRouterParam>>
  params,

  /// The priority of this route. Priority is used to break ties in cases
  /// where there is more than one matching route of equal prefix length.
  ///
  /// In the case of two routes with equal prefix length, the one with the
  /// lowest-numbered priority value wins.
  ///
  /// Default value is 1000. Valid range is 0 through 65535.
  required final pulumi.Input<int> priority,

  /// The ID of the project in which the resource
  /// belongs. If it is not provided, the provider project is used.
  required final pulumi.Input<String> project,

  /// The status of the route, which can be one of the following values:
  /// - 'ACTIVE' for an active route
  /// - 'INACTIVE' for an inactive route
  required final pulumi.Input<String> routeStatus,

  /// The type of this route, which can be one of the following values:
  /// - 'TRANSIT' for a transit route that this router learned from another Cloud Router and will readvertise to one of its BGP peers
  /// - 'SUBNET' for a route from a subnet of the VPC
  /// - 'BGP' for a route learned from a BGP peer of this router
  /// - 'STATIC' for a static route
  required final pulumi.Input<String> routeType,
  required final pulumi.Input<String> selfLink,

  /// A list of instance tags to which this route applies.
  required final pulumi.Input<List<String>> tags,

  /// If potential misconfigurations are detected for this route, this field will be populated with warning messages.
  required final pulumi.Input<List<GetRouterStatusBestRoutesForRouterWarning>>
  warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asPaths':
          pulumi.Input.mapInputValue<
            List<GetRouterStatusBestRoutesForRouterAsPath>,
            List<Map<String, dynamic>>
          >(
            asPaths,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouterStatusBestRoutesForRouterAsPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'creationTimestamp': creationTimestamp,
      'deletionPolicy': deletionPolicy,
      'description': description,
      'destRange': destRange,
      'name': name,
      'network': network,
      'nextHopGateway': nextHopGateway,
      'nextHopHub': nextHopHub,
      'nextHopIlb': nextHopIlb,
      'nextHopInstance': nextHopInstance,
      'nextHopInstanceZone': nextHopInstanceZone,
      'nextHopInterRegionCost': nextHopInterRegionCost,
      'nextHopIp': nextHopIp,
      'nextHopMed': nextHopMed,
      'nextHopNetwork': nextHopNetwork,
      'nextHopOrigin': nextHopOrigin,
      'nextHopPeering': nextHopPeering,
      'nextHopVpnTunnel': nextHopVpnTunnel,
      'params':
          pulumi.Input.mapInputValue<
            List<GetRouterStatusBestRoutesForRouterParam>,
            List<Map<String, dynamic>>
          >(
            params,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouterStatusBestRoutesForRouterParam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'priority': priority,
      'project': project,
      'routeStatus': routeStatus,
      'routeType': routeType,
      'selfLink': selfLink,
      'tags': tags,
      'warnings':
          pulumi.Input.mapInputValue<
            List<GetRouterStatusBestRoutesForRouterWarning>,
            List<Map<String, dynamic>>
          >(
            warnings,
            (value) =>
                pulumi.Input.encodeList<
                  GetRouterStatusBestRoutesForRouterWarning,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asPaths: pulumi.decodeInput(
        map['asPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouterStatusBestRoutesForRouterAsPath.fromMap,
        ),
      ),
      creationTimestamp: pulumi.decodeInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      destRange: pulumi.decodeInput(map['destRange'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      nextHopGateway: pulumi.decodeInput(
        map['nextHopGateway'],
        pulumi.decodeString,
      ),
      nextHopHub: pulumi.decodeInput(map['nextHopHub'], pulumi.decodeString),
      nextHopIlb: pulumi.decodeInput(map['nextHopIlb'], pulumi.decodeString),
      nextHopInstance: pulumi.decodeInput(
        map['nextHopInstance'],
        pulumi.decodeString,
      ),
      nextHopInstanceZone: pulumi.decodeInput(
        map['nextHopInstanceZone'],
        pulumi.decodeString,
      ),
      nextHopInterRegionCost: pulumi.decodeInput(
        map['nextHopInterRegionCost'],
        pulumi.decodeString,
      ),
      nextHopIp: pulumi.decodeInput(map['nextHopIp'], pulumi.decodeString),
      nextHopMed: pulumi.decodeInput(map['nextHopMed'], pulumi.decodeString),
      nextHopNetwork: pulumi.decodeInput(
        map['nextHopNetwork'],
        pulumi.decodeString,
      ),
      nextHopOrigin: pulumi.decodeInput(
        map['nextHopOrigin'],
        pulumi.decodeString,
      ),
      nextHopPeering: pulumi.decodeInput(
        map['nextHopPeering'],
        pulumi.decodeString,
      ),
      nextHopVpnTunnel: pulumi.decodeInput(
        map['nextHopVpnTunnel'],
        pulumi.decodeString,
      ),
      params: pulumi.decodeInput(
        map['params'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouterStatusBestRoutesForRouterParam.fromMap,
        ),
      ),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      routeStatus: pulumi.decodeInput(map['routeStatus'], pulumi.decodeString),
      routeType: pulumi.decodeInput(map['routeType'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      warnings: pulumi.decodeInput(
        map['warnings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRouterStatusBestRoutesForRouterWarning.fromMap,
        ),
      ),
    );
  }
}
