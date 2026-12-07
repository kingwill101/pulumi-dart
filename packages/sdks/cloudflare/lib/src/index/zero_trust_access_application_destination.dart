// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'zero_trust_access_application_destination_override.dart';

class ZeroTrustAccessApplicationDestination {
  /// The CIDR range of the destination. Single IPs will be computed as /32.
  final pulumi.Input<String?>? cidr;
  /// The hostname of the destination. Matches a valid SNI served by an HTTPS origin.
  final pulumi.Input<String?>? hostname;
  /// The L4 protocol of the destination. When omitted, both UDP and TCP traffic will match.
  /// Available values: "tcp", "udp".
  final pulumi.Input<String?>? l4Protocol;
  /// A MCP server id configured in ai-controls. Access will secure the MCP server if accessed through a MCP portal.
  final pulumi.Input<String?>? mcpServerId;
  /// Rules that override how Access handles requests to this destination. Each rule can make a matching path public, bypassing Access authentication. Overrides are supported for public destinations and Worker destinations.
  final pulumi.Input<List<ZeroTrustAccessApplicationDestinationOverride>?>? overrides;
  /// The port range of the destination. Can be a single port or a range of ports. When omitted, all ports will match.
  final pulumi.Input<String?>? portRange;
  /// Available values: "public", "private", "via*mcp*server*portal", "worker", "preview*worker", "all*workers", "all*preview_workers".
  final pulumi.Input<String?>? type;
  /// The URI of the destination. Public destinations' URIs can include a domain and path with [wildcards](https://developers.cloudflare.com/cloudflare-one/policies/access/app-paths/).
  final pulumi.Input<String?>? uri;
  /// The VNET ID to match the destination. When omitted, all VNETs will match.
  final pulumi.Input<String?>? vnetId;
  /// The ID of the Cloudflare Worker to protect with Access. Required when type is `worker` or `previewWorker`.
  final pulumi.Input<String?>? workerId;

  /// Creates a new [ZeroTrustAccessApplicationDestination].
  /// [cidr] The CIDR range of the destination. Single IPs will be computed as /32.
  /// [hostname] The hostname of the destination. Matches a valid SNI served by an HTTPS origin.
  /// [l4Protocol] The L4 protocol of the destination. When omitted, both UDP and TCP traffic will match.
  /// [mcpServerId] A MCP server id configured in ai-controls. Access will secure the MCP server if accessed through a MCP portal.
  /// [overrides] Rules that override how Access handles requests to this destination. Each rule can make a matching path public, bypassing Access authentication. Overrides are supported for public destinations and Worker destinations.
  /// [portRange] The port range of the destination. Can be a single port or a range of ports. When omitted, all ports will match.
  /// [type] Available values: "public", "private", "via*mcp*server*portal", "worker", "preview*worker", "all*workers", "all*preview_workers".
  /// [uri] The URI of the destination. Public destinations' URIs can include a domain and path with [wildcards](https://developers.cloudflare.com/cloudflare-one/policies/access/app-paths/).
  /// [vnetId] The VNET ID to match the destination. When omitted, all VNETs will match.
  /// [workerId] The ID of the Cloudflare Worker to protect with Access. Required when type is `worker` or `previewWorker`.
  const ZeroTrustAccessApplicationDestination({
    this.cidr,
    this.hostname,
    this.l4Protocol,
    this.mcpServerId,
    this.overrides,
    this.portRange,
    this.type,
    this.uri,
    this.vnetId,
    this.workerId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidr': ?cidr,
      'hostname': ?hostname,
      'l4Protocol': ?l4Protocol,
      'mcpServerId': ?mcpServerId,
      'overrides': ?pulumi.Input.mapOptionalInputValue<List<ZeroTrustAccessApplicationDestinationOverride>, List<Map<String, dynamic>>>(overrides, (value) => pulumi.Input.encodeList<ZeroTrustAccessApplicationDestinationOverride, Map<String, dynamic>>(value, (value) => value.toMap())),
      'portRange': ?portRange,
      'type': ?type,
      'uri': ?uri,
      'vnetId': ?vnetId,
      'workerId': ?workerId,
    };
  }

  factory ZeroTrustAccessApplicationDestination.fromMap(Map<String, dynamic> map) {
    return ZeroTrustAccessApplicationDestination(
      cidr: (() { final guardedValue = map['cidr']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      hostname: (() { final guardedValue = map['hostname']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      l4Protocol: (() { final guardedValue = map['l4Protocol']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      mcpServerId: (() { final guardedValue = map['mcpServerId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      overrides: (() { final guardedValue = map['overrides']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<ZeroTrustAccessApplicationDestinationOverride>(guardedValue, (value) => ZeroTrustAccessApplicationDestinationOverride.fromMap((value as Map).cast<String, dynamic>()))); })(),
      portRange: (() { final guardedValue = map['portRange']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      type: (() { final guardedValue = map['type']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      uri: (() { final guardedValue = map['uri']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      vnetId: (() { final guardedValue = map['vnetId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      workerId: (() { final guardedValue = map['workerId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
