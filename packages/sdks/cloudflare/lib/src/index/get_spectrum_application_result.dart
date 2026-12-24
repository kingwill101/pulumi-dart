// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spectrum_application_dns.dart';
import 'get_spectrum_application_edge_ips.dart';
import 'get_spectrum_application_filter.dart';
import 'get_spectrum_application_origin_dns.dart';

/// Result data returned by getSpectrumApplication.
class const GetSpectrumApplicationResult({
  /// App identifier.
  final String? appId,

  /// Enables Argo Smart Routing for this application.
  /// Notes: Only available for TCP or UDP applications with trafficType set to "direct".
  final bool? argoSmartRouting,

  /// When the Application was created.
  final String? createdOn,

  /// The name and type of DNS record for the Spectrum application.
  final GetSpectrumApplicationDns? dns,

  /// ALPN protocol IDs the edge offers on client TLS connections, in preference order, for example `["h2"]` for gRPC or `["postgresql"]` for PostgreSQL direct TLS. When set, clients that offer none of these protocols, or no ALPN at all, are disconnected. Empty means no ALPN.
  /// Notes: Requires tls "flexible", "full" or "strict", and is not available with trafficType "ftp". IDs are case-sensitive and unique, each 1 to 255 bytes; the list encodes to at most 65535 bytes, counting each ID plus one length byte.
  final List<String>? edgeAlpnProtocols,

  /// The anycast edge IP configuration for the hostname of this application.
  final GetSpectrumApplicationEdgeIps? edgeIps,
  final GetSpectrumApplicationFilter? filter,

  /// App identifier.
  final String? id,

  /// Enables IP Access Rules for this application.
  /// Notes: Only available for TCP applications.
  final bool? ipFirewall,

  /// When the Application was last modified.
  final String? modifiedOn,

  /// List of origin IP addresses. Array may contain multiple IP addresses for load balancing.
  final List<String>? originDirects,

  /// The name and type of DNS record for the Spectrum application.
  final GetSpectrumApplicationOriginDns? originDns,

  /// The destination port at the origin. Only specified in conjunction with origin_dns. May use an integer to specify a single origin port, for example `1000`, or a string to specify a range of origin ports, for example `"1000-2000"`.
  /// Notes: If specifying a port range, the number of ports in the range must match the number of ports specified in the "protocol" field.
  final dynamic originPort,

  /// Optional Worker script tag (worker ID) to use as the application's origin. Requires traffic*type "worker"; mutually exclusive with origin*direct, origin*dns, origin*port, proxy*protocol, and argo*smart_routing. For TCP applications, tls may be "off" or "flexible"; UDP applications require tls "off".
  final String? originWorkerId,

  /// Name of the Worker origin. Omitted when the Worker is not found or its name cannot be resolved.
  final String? originWorkerName,

  /// Lookup status of the Worker origin. Unknown indicates that its name could not be resolved. Only returned for Worker origins.
  /// Available values: "available", "notFound", "unknown".
  final String? originWorkerStatus,

  /// The port configuration at Cloudflare's edge. May specify a single port, for example `"tcp/1000"`, or a range of ports, for example `"tcp/1000-2000"`.
  final String? protocol,

  /// Enables Proxy Protocol to the origin. Refer to [Enable Proxy protocol](https://developers.cloudflare.com/spectrum/getting-started/proxy-protocol/) for implementation details on PROXY Protocol V1, PROXY Protocol V2, and Simple Proxy Protocol.
  /// Available values: "off", "v1", "v2", "simple".
  final String? proxyProtocol,

  /// The type of TLS termination associated with the application.
  /// Available values: "off", "flexible", "full", "strict".
  final String? tls,

  /// Determines how data travels from the edge to your origin. When set to "direct", Spectrum will send traffic directly to your origin, and the application's type is derived from the `protocol`. When set to "http" or "https", Spectrum will apply Cloudflare's HTTP/HTTPS features as it sends traffic to your origin, and the application type matches this property exactly. When set to "worker", traffic is sent to the Worker specified by `originWorkerId`.
  final String? trafficType,
  final String? virtualNetworkId,

  /// Zone identifier.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'argoSmartRouting': ?argoSmartRouting,
      'createdOn': ?createdOn,
      'dns': ?dns?.toMap(),
      'edgeAlpnProtocols': ?edgeAlpnProtocols,
      'edgeIps': ?edgeIps?.toMap(),
      'filter': ?filter?.toMap(),
      'id': ?id,
      'ipFirewall': ?ipFirewall,
      'modifiedOn': ?modifiedOn,
      'originDirects': ?originDirects,
      'originDns': ?originDns?.toMap(),
      'originPort': ?originPort,
      'originWorkerId': ?originWorkerId,
      'originWorkerName': ?originWorkerName,
      'originWorkerStatus': ?originWorkerStatus,
      'protocol': ?protocol,
      'proxyProtocol': ?proxyProtocol,
      'tls': ?tls,
      'trafficType': ?trafficType,
      'virtualNetworkId': ?virtualNetworkId,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      argoSmartRouting: pulumi.decodeOptional(
        map['argoSmartRouting'],
        pulumi.decodeBool,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      dns: pulumi.decodeNullableObject(
        map['dns'],
        GetSpectrumApplicationDns.fromMap,
      ),
      edgeAlpnProtocols: pulumi.decodeOptional(
        map['edgeAlpnProtocols'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      edgeIps: pulumi.decodeNullableObject(
        map['edgeIps'],
        GetSpectrumApplicationEdgeIps.fromMap,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetSpectrumApplicationFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipFirewall: pulumi.decodeOptional(map['ipFirewall'], pulumi.decodeBool),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      originDirects: pulumi.decodeOptional(
        map['originDirects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      originDns: pulumi.decodeNullableObject(
        map['originDns'],
        GetSpectrumApplicationOriginDns.fromMap,
      ),
      originPort: pulumi.decodeOptional(map['originPort'], (value) => value),
      originWorkerId: pulumi.decodeOptional(
        map['originWorkerId'],
        pulumi.decodeString,
      ),
      originWorkerName: pulumi.decodeOptional(
        map['originWorkerName'],
        pulumi.decodeString,
      ),
      originWorkerStatus: pulumi.decodeOptional(
        map['originWorkerStatus'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      proxyProtocol: pulumi.decodeOptional(
        map['proxyProtocol'],
        pulumi.decodeString,
      ),
      tls: pulumi.decodeOptional(map['tls'], pulumi.decodeString),
      trafficType: pulumi.decodeOptional(
        map['trafficType'],
        pulumi.decodeString,
      ),
      virtualNetworkId: pulumi.decodeOptional(
        map['virtualNetworkId'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
