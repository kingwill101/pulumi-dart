// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'spectrum_application_dns.dart';
import 'spectrum_application_edge_ips.dart';
import 'spectrum_application_origin_dns.dart';

/// Input properties used for looking up and filtering SpectrumApplication resources.
class SpectrumApplicationState {
  /// Enables Argo Smart Routing for this application.
  /// Notes: Only available for TCP or UDP applications with trafficType set to "direct".
  final pulumi.Input<bool?>? argoSmartRouting;
  /// When the Application was created.
  final pulumi.Input<String?>? createdOn;
  /// The name and type of DNS record for the Spectrum application.
  final pulumi.Input<SpectrumApplicationDns?>? dns;
  /// ALPN protocol IDs the edge offers on client TLS connections, in preference order, for example `["h2"]` for gRPC or `["postgresql"]` for PostgreSQL direct TLS. When set, clients that offer none of these protocols, or no ALPN at all, are disconnected. Empty means no ALPN.
  /// Notes: Requires tls "flexible", "full" or "strict", and is not available with trafficType "ftp". IDs are case-sensitive and unique, each 1 to 255 bytes; the list encodes to at most 65535 bytes, counting each ID plus one length byte.
  final pulumi.Input<List<String>?>? edgeAlpnProtocols;
  /// The anycast edge IP configuration for the hostname of this application.
  final pulumi.Input<SpectrumApplicationEdgeIps?>? edgeIps;
  /// Enables IP Access Rules for this application.
  /// Notes: Only available for TCP applications.
  final pulumi.Input<bool?>? ipFirewall;
  /// When the Application was last modified.
  final pulumi.Input<String?>? modifiedOn;
  /// List of origin IP addresses. Array may contain multiple IP addresses for load balancing.
  final pulumi.Input<List<String>?>? originDirects;
  /// The name and type of DNS record for the Spectrum application.
  final pulumi.Input<SpectrumApplicationOriginDns?>? originDns;
  /// The destination port at the origin. Only specified in conjunction with origin_dns. May use an integer to specify a single origin port, for example `1000`, or a string to specify a range of origin ports, for example `"1000-2000"`.
  /// Notes: If specifying a port range, the number of ports in the range must match the number of ports specified in the "protocol" field.
  final pulumi.Input<dynamic>? originPort;
  /// Optional Worker script tag (worker ID) to use as the application's origin. Requires traffic*type "worker"; mutually exclusive with origin*direct, origin*dns, origin*port, proxy*protocol, and argo*smart_routing. For TCP applications, tls may be "off" or "flexible"; UDP applications require tls "off".
  final pulumi.Input<String?>? originWorkerId;
  /// Name of the Worker origin. Omitted when the Worker is not found or its name cannot be resolved.
  final pulumi.Input<String?>? originWorkerName;
  /// Lookup status of the Worker origin. Unknown indicates that its name could not be resolved. Only returned for Worker origins.
  /// Available values: "available", "notFound", "unknown".
  final pulumi.Input<String?>? originWorkerStatus;
  /// The port configuration at Cloudflare's edge. May specify a single port, for example `"tcp/1000"`, or a range of ports, for example `"tcp/1000-2000"`.
  final pulumi.Input<String?>? protocol;
  /// Enables Proxy Protocol to the origin. Refer to [Enable Proxy protocol](https://developers.cloudflare.com/spectrum/getting-started/proxy-protocol/) for implementation details on PROXY Protocol V1, PROXY Protocol V2, and Simple Proxy Protocol.
  /// Available values: "off", "v1", "v2", "simple".
  final pulumi.Input<String?>? proxyProtocol;
  /// The type of TLS termination associated with the application.
  /// Available values: "off", "flexible", "full", "strict".
  final pulumi.Input<String?>? tls;
  /// Determines how data travels from the edge to your origin. When set to "direct", Spectrum will send traffic directly to your origin, and the application's type is derived from the `protocol`. When set to "http" or "https", Spectrum will apply Cloudflare's HTTP/HTTPS features as it sends traffic to your origin, and the application type matches this property exactly. When set to "worker", traffic is sent to the Worker specified by `originWorkerId`.
  final pulumi.Input<String?>? trafficType;
  /// Optional UUID of a virtual network for routing origin traffic through tunnel virtual networks.
  final pulumi.Input<String?>? virtualNetworkId;
  /// Zone identifier.
  final pulumi.Input<String?>? zoneId;

  /// Creates a new [SpectrumApplicationState].
  /// [argoSmartRouting] Enables Argo Smart Routing for this application.
  /// [createdOn] When the Application was created.
  /// [dns] The name and type of DNS record for the Spectrum application.
  /// [edgeAlpnProtocols] ALPN protocol IDs the edge offers on client TLS connections, in preference order, for example `["h2"]` for gRPC or `["postgresql"]` for PostgreSQL direct TLS. When set, clients that offer none of these protocols, or no ALPN at all, are disconnected. Empty means no ALPN.
  /// [edgeIps] The anycast edge IP configuration for the hostname of this application.
  /// [ipFirewall] Enables IP Access Rules for this application.
  /// [modifiedOn] When the Application was last modified.
  /// [originDirects] List of origin IP addresses. Array may contain multiple IP addresses for load balancing.
  /// [originDns] The name and type of DNS record for the Spectrum application.
  /// [originPort] The destination port at the origin. Only specified in conjunction with origin_dns. May use an integer to specify a single origin port, for example `1000`, or a string to specify a range of origin ports, for example `"1000-2000"`.
  /// [originWorkerId] Optional Worker script tag (worker ID) to use as the application's origin. Requires traffic*type "worker"; mutually exclusive with origin*direct, origin*dns, origin*port, proxy*protocol, and argo*smart_routing. For TCP applications, tls may be "off" or "flexible"; UDP applications require tls "off".
  /// [originWorkerName] Name of the Worker origin. Omitted when the Worker is not found or its name cannot be resolved.
  /// [originWorkerStatus] Lookup status of the Worker origin. Unknown indicates that its name could not be resolved. Only returned for Worker origins.
  /// [protocol] The port configuration at Cloudflare's edge. May specify a single port, for example `"tcp/1000"`, or a range of ports, for example `"tcp/1000-2000"`.
  /// [proxyProtocol] Enables Proxy Protocol to the origin. Refer to [Enable Proxy protocol](https://developers.cloudflare.com/spectrum/getting-started/proxy-protocol/) for implementation details on PROXY Protocol V1, PROXY Protocol V2, and Simple Proxy Protocol.
  /// [tls] The type of TLS termination associated with the application.
  /// [trafficType] Determines how data travels from the edge to your origin. When set to "direct", Spectrum will send traffic directly to your origin, and the application's type is derived from the `protocol`. When set to "http" or "https", Spectrum will apply Cloudflare's HTTP/HTTPS features as it sends traffic to your origin, and the application type matches this property exactly. When set to "worker", traffic is sent to the Worker specified by `originWorkerId`.
  /// [virtualNetworkId] Optional UUID of a virtual network for routing origin traffic through tunnel virtual networks.
  /// [zoneId] Zone identifier.
  const SpectrumApplicationState({
    this.argoSmartRouting,
    this.createdOn,
    this.dns,
    this.edgeAlpnProtocols,
    this.edgeIps,
    this.ipFirewall,
    this.modifiedOn,
    this.originDirects,
    this.originDns,
    this.originPort,
    this.originWorkerId,
    this.originWorkerName,
    this.originWorkerStatus,
    this.protocol,
    this.proxyProtocol,
    this.tls,
    this.trafficType,
    this.virtualNetworkId,
    this.zoneId,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argoSmartRouting': ?argoSmartRouting,
      'createdOn': ?createdOn,
      'dns': ?pulumi.Input.mapOptionalInputValue<SpectrumApplicationDns, Map<String, dynamic>>(dns, (value) => value.toMap()),
      'edgeAlpnProtocols': ?edgeAlpnProtocols,
      'edgeIps': ?pulumi.Input.mapOptionalInputValue<SpectrumApplicationEdgeIps, Map<String, dynamic>>(edgeIps, (value) => value.toMap()),
      'ipFirewall': ?ipFirewall,
      'modifiedOn': ?modifiedOn,
      'originDirects': ?originDirects,
      'originDns': ?pulumi.Input.mapOptionalInputValue<SpectrumApplicationOriginDns, Map<String, dynamic>>(originDns, (value) => value.toMap()),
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

  factory SpectrumApplicationState.fromMap(Map<String, dynamic> map) {
    return SpectrumApplicationState(
      argoSmartRouting: (() { final guardedValue = map['argoSmartRouting']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      createdOn: (() { final guardedValue = map['createdOn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      dns: (() { final guardedValue = map['dns']; if (guardedValue == null) return null; return pulumi.Input.fromValue(SpectrumApplicationDns.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      edgeAlpnProtocols: (() { final guardedValue = map['edgeAlpnProtocols']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      edgeIps: (() { final guardedValue = map['edgeIps']; if (guardedValue == null) return null; return pulumi.Input.fromValue(SpectrumApplicationEdgeIps.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      ipFirewall: (() { final guardedValue = map['ipFirewall']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
      modifiedOn: (() { final guardedValue = map['modifiedOn']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      originDirects: (() { final guardedValue = map['originDirects']; if (guardedValue == null) return null; return pulumi.Input.fromValue((guardedValue as List).cast<String>()); })(),
      originDns: (() { final guardedValue = map['originDns']; if (guardedValue == null) return null; return pulumi.Input.fromValue(SpectrumApplicationOriginDns.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      originPort: (() { final guardedValue = map['originPort']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue); })(),
      originWorkerId: (() { final guardedValue = map['originWorkerId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      originWorkerName: (() { final guardedValue = map['originWorkerName']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      originWorkerStatus: (() { final guardedValue = map['originWorkerStatus']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      protocol: (() { final guardedValue = map['protocol']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      proxyProtocol: (() { final guardedValue = map['proxyProtocol']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      tls: (() { final guardedValue = map['tls']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      trafficType: (() { final guardedValue = map['trafficType']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      virtualNetworkId: (() { final guardedValue = map['virtualNetworkId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      zoneId: (() { final guardedValue = map['zoneId']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
    );
  }
}
