// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'route_as_path_response_compute_v1.dart';
import 'route_warnings_item_response_compute_v1.dart';

/// Result data returned by getRoute.
class const GetRouteComputeV1Result({
  /// AS path.
  final List<RouteAsPathResponseComputeV1>? asPaths,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// An optional description of this resource. Provide this field when you create the resource.
  final String? description,

  /// The destination range of outgoing packets that this route applies to. Both IPv4 and IPv6 are supported. Must specify an IPv4 range (e.g. 192.0.2.0/24) or an IPv6 range in RFC 4291 format (e.g. 2001:db8::/32). IPv6 range will be displayed using RFC 5952 compressed format.
  final String? destRange,

  /// Type of this resource. Always compute#routes for Route resources.
  final String? kind,

  /// Name of the resource. Provided by the client when the resource is created. The name must be 1-63 characters long, and comply with RFC1035. Specifically, the name must be 1-63 characters long and match the regular expression `[a-z]([-a-z0-9]*[a-z0-9])?`. The first character must be a lowercase letter, and all following characters (except for the last character) must be a dash, lowercase letter, or digit. The last character must be a lowercase letter or digit.
  final String? name,

  /// Fully-qualified URL of the network that this route applies to.
  final String? network,

  /// The URL to a gateway that should handle matching packets. You can only specify the internet gateway using a full or partial valid URL: projects/ project/global/gateways/default-internet-gateway
  final String? nextHopGateway,

  /// The full resource name of the Network Connectivity Center hub that will handle matching packets.
  final String? nextHopHub,

  /// The URL to a forwarding rule of type loadBalancingScheme=INTERNAL that should handle matching packets or the IP address of the forwarding Rule. For example, the following are all valid URLs: - 10.128.0.56 - https://www.googleapis.com/compute/v1/projects/project/regions/region /forwardingRules/forwardingRule - regions/region/forwardingRules/forwardingRule
  final String? nextHopIlb,

  /// The URL to an instance that should handle matching packets. You can specify this as a full or partial URL. For example: https://www.googleapis.com/compute/v1/projects/project/zones/zone/instances/
  final String? nextHopInstance,

  /// The network IP address of an instance that should handle matching packets. Both IPv6 address and IPv4 addresses are supported. Must specify an IPv4 address in dot-decimal notation (e.g. 192.0.2.99) or an IPv6 address in RFC 4291 format (e.g. 2001:db8::2d9:51:0:0 or 2001:db8:0:0:2d9:51:0:0). IPv6 addresses will be displayed using RFC 5952 compressed format (e.g. 2001:db8::2d9:51:0:0). Should never be an IPv4-mapped IPv6 address.
  final String? nextHopIp,

  /// The URL of the local network if it should handle matching packets.
  final String? nextHopNetwork,

  /// The network peering name that should handle matching packets, which should conform to RFC1035.
  final String? nextHopPeering,

  /// The URL to a VpnTunnel that should handle matching packets.
  final String? nextHopVpnTunnel,

  /// The priority of this route. Priority is used to break ties in cases where there is more than one matching route of equal prefix length. In cases where multiple routes have equal prefix length, the one with the lowest-numbered priority value wins. The default value is `1000`. The priority value must be from `0` to `65535`, inclusive.
  final int? priority,

  /// [Output only] The status of the route.
  final String? routeStatus,

  /// The type of this route, which can be one of the following values: - 'TRANSIT' for a transit route that this router learned from another Cloud Router and will readvertise to one of its BGP peers - 'SUBNET' for a route from a subnet of the VPC - 'BGP' for a route learned from a BGP peer of this router - 'STATIC' for a static route
  final String? routeType,

  /// Server-defined fully-qualified URL for this resource.
  final String? selfLink,

  /// A list of instance tags to which this route applies.
  final List<String>? tags,

  /// If potential misconfigurations are detected for this route, this field will be populated with warning messages.
  final List<RouteWarningsItemResponseComputeV1>? warnings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asPaths': ?switch (asPaths) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RouteAsPathResponseComputeV1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'creationTimestamp': ?creationTimestamp,
      'description': ?description,
      'destRange': ?destRange,
      'kind': ?kind,
      'name': ?name,
      'network': ?network,
      'nextHopGateway': ?nextHopGateway,
      'nextHopHub': ?nextHopHub,
      'nextHopIlb': ?nextHopIlb,
      'nextHopInstance': ?nextHopInstance,
      'nextHopIp': ?nextHopIp,
      'nextHopNetwork': ?nextHopNetwork,
      'nextHopPeering': ?nextHopPeering,
      'nextHopVpnTunnel': ?nextHopVpnTunnel,
      'priority': ?priority,
      'routeStatus': ?routeStatus,
      'routeType': ?routeType,
      'selfLink': ?selfLink,
      'tags': ?tags,
      'warnings': ?switch (warnings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RouteWarningsItemResponseComputeV1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asPaths: pulumi.decodeOptional(
        map['asPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          RouteAsPathResponseComputeV1.fromMap,
        ),
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destRange: pulumi.decodeOptional(map['destRange'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      nextHopGateway: pulumi.decodeOptional(
        map['nextHopGateway'],
        pulumi.decodeString,
      ),
      nextHopHub: pulumi.decodeOptional(map['nextHopHub'], pulumi.decodeString),
      nextHopIlb: pulumi.decodeOptional(map['nextHopIlb'], pulumi.decodeString),
      nextHopInstance: pulumi.decodeOptional(
        map['nextHopInstance'],
        pulumi.decodeString,
      ),
      nextHopIp: pulumi.decodeOptional(map['nextHopIp'], pulumi.decodeString),
      nextHopNetwork: pulumi.decodeOptional(
        map['nextHopNetwork'],
        pulumi.decodeString,
      ),
      nextHopPeering: pulumi.decodeOptional(
        map['nextHopPeering'],
        pulumi.decodeString,
      ),
      nextHopVpnTunnel: pulumi.decodeOptional(
        map['nextHopVpnTunnel'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      routeStatus: pulumi.decodeOptional(
        map['routeStatus'],
        pulumi.decodeString,
      ),
      routeType: pulumi.decodeOptional(map['routeType'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      warnings: pulumi.decodeOptional(
        map['warnings'],
        (value) => pulumi.decodeObjectList(
          value,
          RouteWarningsItemResponseComputeV1.fromMap,
        ),
      ),
    );
  }
}
