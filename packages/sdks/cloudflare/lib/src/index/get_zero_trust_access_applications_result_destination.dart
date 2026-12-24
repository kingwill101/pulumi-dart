// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_access_applications_result_destination_override.dart';

class const GetZeroTrustAccessApplicationsResultDestination({
  /// The CIDR range of the destination. Single IPs will be computed as /32.
  required final pulumi.Input<String> cidr,

  /// The hostname of the destination. Matches a valid SNI served by an HTTPS origin.
  required final pulumi.Input<String> hostname,

  /// The L4 protocol of the destination. When omitted, both UDP and TCP traffic will match.
  /// Available values: "tcp", "udp".
  required final pulumi.Input<String> l4Protocol,

  /// A MCP server id configured in ai-controls. Access will secure the MCP server if accessed through a MCP portal.
  final pulumi.Input<String?>? mcpServerId,

  /// Rules that override how Access handles requests to this destination. Each rule can make a matching path public, bypassing Access authentication. Overrides are supported for public destinations and Worker destinations.
  required final pulumi.Input<
    List<GetZeroTrustAccessApplicationsResultDestinationOverride>
  >
  overrides,

  /// The port range of the destination. Can be a single port or a range of ports. When omitted, all ports will match.
  required final pulumi.Input<String> portRange,

  /// Available values: "public", "private", "via*mcp*server*portal", "worker", "preview*worker", "all*workers", "all*preview_workers".
  required final pulumi.Input<String> type,

  /// The URI of the destination. Public destinations' URIs can include a domain and path with [wildcards](https://developers.cloudflare.com/cloudflare-one/policies/access/app-paths/).
  required final pulumi.Input<String> uri,

  /// The VNET ID to match the destination. When omitted, all VNETs will match.
  required final pulumi.Input<String> vnetId,

  /// The ID of the Cloudflare Worker to protect with Access. Required when type is `worker` or `previewWorker`.
  required final pulumi.Input<String> workerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': cidr,
      'hostname': hostname,
      'l4Protocol': l4Protocol,
      'mcpServerId': ?mcpServerId,
      'overrides':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustAccessApplicationsResultDestinationOverride>,
            List<Map<String, dynamic>>
          >(
            overrides,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustAccessApplicationsResultDestinationOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'portRange': portRange,
      'type': type,
      'uri': uri,
      'vnetId': vnetId,
      'workerId': workerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString),
      hostname: pulumi.decodeInput(map['hostname'], pulumi.decodeString),
      l4Protocol: pulumi.decodeInput(map['l4Protocol'], pulumi.decodeString),
      mcpServerId: pulumi.decodeOptionalInput(
        map['mcpServerId'],
        pulumi.decodeString,
      ),
      overrides: pulumi.decodeInput(
        map['overrides'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustAccessApplicationsResultDestinationOverride.fromMap,
        ),
      ),
      portRange: pulumi.decodeInput(map['portRange'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      vnetId: pulumi.decodeInput(map['vnetId'], pulumi.decodeString),
      workerId: pulumi.decodeInput(map['workerId'], pulumi.decodeString),
    );
  }
}
