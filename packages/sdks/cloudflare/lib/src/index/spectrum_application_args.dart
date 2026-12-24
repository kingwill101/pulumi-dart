// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spectrum_application_dns.dart';
import 'spectrum_application_edge_ips.dart';
import 'spectrum_application_origin_dns.dart';

/// {@template pulumi_index_spectrum_application_spectrum_application_args_doc}
/// The set of arguments for SpectrumApplication.
/// {@endtemplate}
/// {@macro pulumi_index_spectrum_application_spectrum_application_args_doc}
class const SpectrumApplicationArgs({
  /// Enables Argo Smart Routing for this application.
  /// Notes: Only available for TCP or UDP applications with trafficType set to "direct".
  final pulumi.Input<bool?>? argoSmartRouting,

  /// The name and type of DNS record for the Spectrum application.
  required final pulumi.Input<SpectrumApplicationDns> dns,

  /// ALPN protocol IDs the edge offers on client TLS connections, in preference order, for example `["h2"]` for gRPC or `["postgresql"]` for PostgreSQL direct TLS. When set, clients that offer none of these protocols, or no ALPN at all, are disconnected. Empty means no ALPN.
  /// Notes: Requires tls "flexible", "full" or "strict", and is not available with trafficType "ftp". IDs are case-sensitive and unique, each 1 to 255 bytes; the list encodes to at most 65535 bytes, counting each ID plus one length byte.
  final pulumi.Input<List<String>?>? edgeAlpnProtocols,

  /// The anycast edge IP configuration for the hostname of this application.
  final pulumi.Input<SpectrumApplicationEdgeIps?>? edgeIps,

  /// Enables IP Access Rules for this application.
  /// Notes: Only available for TCP applications.
  final pulumi.Input<bool?>? ipFirewall,

  /// List of origin IP addresses. Array may contain multiple IP addresses for load balancing.
  final pulumi.Input<List<String>?>? originDirects,

  /// The name and type of DNS record for the Spectrum application.
  final pulumi.Input<SpectrumApplicationOriginDns?>? originDns,

  /// The destination port at the origin. Only specified in conjunction with origin_dns. May use an integer to specify a single origin port, for example `1000`, or a string to specify a range of origin ports, for example `"1000-2000"`.
  /// Notes: If specifying a port range, the number of ports in the range must match the number of ports specified in the "protocol" field.
  final pulumi.Input<dynamic>? originPort,

  /// Optional Worker script tag (worker ID) to use as the application's origin. Requires traffic*type "worker"; mutually exclusive with origin*direct, origin*dns, origin*port, proxy*protocol, and argo*smart_routing. For TCP applications, tls may be "off" or "flexible"; UDP applications require tls "off".
  final pulumi.Input<String?>? originWorkerId,

  /// The port configuration at Cloudflare's edge. May specify a single port, for example `"tcp/1000"`, or a range of ports, for example `"tcp/1000-2000"`.
  required final pulumi.Input<String> protocol,

  /// Enables Proxy Protocol to the origin. Refer to [Enable Proxy protocol](https://developers.cloudflare.com/spectrum/getting-started/proxy-protocol/) for implementation details on PROXY Protocol V1, PROXY Protocol V2, and Simple Proxy Protocol.
  /// Available values: "off", "v1", "v2", "simple".
  final pulumi.Input<String?>? proxyProtocol,

  /// The type of TLS termination associated with the application.
  /// Available values: "off", "flexible", "full", "strict".
  final pulumi.Input<String?>? tls,

  /// Determines how data travels from the edge to your origin. When set to "direct", Spectrum will send traffic directly to your origin, and the application's type is derived from the `protocol`. When set to "http" or "https", Spectrum will apply Cloudflare's HTTP/HTTPS features as it sends traffic to your origin, and the application type matches this property exactly. When set to "worker", traffic is sent to the Worker specified by `originWorkerId`.
  final pulumi.Input<String?>? trafficType,

  /// Optional UUID of a virtual network for routing origin traffic through tunnel virtual networks.
  final pulumi.Input<String?>? virtualNetworkId,

  /// Zone identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argoSmartRouting': ?argoSmartRouting,
      'dns':
          pulumi.Input.mapInputValue<
            SpectrumApplicationDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'edgeAlpnProtocols': ?edgeAlpnProtocols,
      'edgeIps':
          ?pulumi.Input.mapOptionalInputValue<
            SpectrumApplicationEdgeIps,
            Map<String, dynamic>
          >(edgeIps, (value) => value.toMap()),
      'ipFirewall': ?ipFirewall,
      'originDirects': ?originDirects,
      'originDns':
          ?pulumi.Input.mapOptionalInputValue<
            SpectrumApplicationOriginDns,
            Map<String, dynamic>
          >(originDns, (value) => value.toMap()),
      'originPort': ?originPort,
      'originWorkerId': ?originWorkerId,
      'protocol': protocol,
      'proxyProtocol': ?proxyProtocol,
      'tls': ?tls,
      'trafficType': ?trafficType,
      'virtualNetworkId': ?virtualNetworkId,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      argoSmartRouting: pulumi.decodeOptionalInput(
        map['argoSmartRouting'],
        pulumi.decodeBool,
      ),
      dns: pulumi.decodeObjectInput(map['dns'], SpectrumApplicationDns.fromMap),
      edgeAlpnProtocols: pulumi.decodeOptionalInput(
        map['edgeAlpnProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      edgeIps: pulumi.decodeOptionalObjectInput(
        map['edgeIps'],
        SpectrumApplicationEdgeIps.fromMap,
      ),
      ipFirewall: pulumi.decodeOptionalInput(
        map['ipFirewall'],
        pulumi.decodeBool,
      ),
      originDirects: pulumi.decodeOptionalInput(
        map['originDirects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      originDns: pulumi.decodeOptionalObjectInput(
        map['originDns'],
        SpectrumApplicationOriginDns.fromMap,
      ),
      originPort: pulumi.decodeOptionalInput(
        map['originPort'],
        (value) => value,
      ),
      originWorkerId: pulumi.decodeOptionalInput(
        map['originWorkerId'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      proxyProtocol: pulumi.decodeOptionalInput(
        map['proxyProtocol'],
        pulumi.decodeString,
      ),
      tls: pulumi.decodeOptionalInput(map['tls'], pulumi.decodeString),
      trafficType: pulumi.decodeOptionalInput(
        map['trafficType'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeOptionalInput(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
