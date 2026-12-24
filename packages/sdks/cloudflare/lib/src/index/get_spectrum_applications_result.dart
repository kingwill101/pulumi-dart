// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spectrum_applications_result_dns.dart';
import 'get_spectrum_applications_result_edge_ips.dart';
import 'get_spectrum_applications_result_origin_dns.dart';

class const GetSpectrumApplicationsResult({
  /// Enables Argo Smart Routing for this application.
  /// Notes: Only available for TCP applications with trafficType set to "direct".
  required final pulumi.Input<bool> argoSmartRouting,

  /// When the Application was created.
  required final pulumi.Input<String> createdOn,

  /// The name and type of DNS record for the Spectrum application.
  required final pulumi.Input<GetSpectrumApplicationsResultDns> dns,

  /// The anycast edge IP configuration for the hostname of this application.
  required final pulumi.Input<GetSpectrumApplicationsResultEdgeIps> edgeIps,

  /// App identifier.
  required final pulumi.Input<String> id,

  /// Enables IP Access Rules for this application.
  /// Notes: Only available for TCP applications.
  required final pulumi.Input<bool> ipFirewall,

  /// When the Application was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// List of origin IP addresses. Array may contain multiple IP addresses for load balancing.
  required final pulumi.Input<List<String>> originDirects,

  /// The name and type of DNS record for the Spectrum application.
  required final pulumi.Input<GetSpectrumApplicationsResultOriginDns> originDns,

  /// The destination port at the origin. Only specified in conjunction with origin_dns. May use an integer to specify a single origin port, for example `1000`, or a string to specify a range of origin ports, for example `"1000-2000"`.
  /// Notes: If specifying a port range, the number of ports in the range must match the number of ports specified in the "protocol" field.
  required final pulumi.Input<dynamic> originPort,

  /// The port configuration at Cloudflare's edge. May specify a single port, for example `"tcp/1000"`, or a range of ports, for example `"tcp/1000-2000"`.
  required final pulumi.Input<String> protocol,

  /// Enables Proxy Protocol to the origin. Refer to [Enable Proxy protocol](https://developers.cloudflare.com/spectrum/getting-started/proxy-protocol/) for implementation details on PROXY Protocol V1, PROXY Protocol V2, and Simple Proxy Protocol.
  /// Available values: "off", "v1", "v2", "simple".
  required final pulumi.Input<String> proxyProtocol,

  /// The type of TLS termination associated with the application.
  /// Available values: "off", "flexible", "full", "strict".
  required final pulumi.Input<String> tls,

  /// Determines how data travels from the edge to your origin. When set to "direct", Spectrum will send traffic directly to your origin, and the application's type is derived from the `protocol`. When set to "http" or "https", Spectrum will apply Cloudflare's HTTP/HTTPS features as it sends traffic to your origin, and the application type matches this property exactly.
  /// Available values: "direct", "http", "https".
  required final pulumi.Input<String> trafficType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argoSmartRouting': argoSmartRouting,
      'createdOn': createdOn,
      'dns':
          pulumi.Input.mapInputValue<
            GetSpectrumApplicationsResultDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'edgeIps':
          pulumi.Input.mapInputValue<
            GetSpectrumApplicationsResultEdgeIps,
            Map<String, dynamic>
          >(edgeIps, (value) => value.toMap()),
      'id': id,
      'ipFirewall': ipFirewall,
      'modifiedOn': modifiedOn,
      'originDirects': originDirects,
      'originDns':
          pulumi.Input.mapInputValue<
            GetSpectrumApplicationsResultOriginDns,
            Map<String, dynamic>
          >(originDns, (value) => value.toMap()),
      'originPort': originPort,
      'protocol': protocol,
      'proxyProtocol': proxyProtocol,
      'tls': tls,
      'trafficType': trafficType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      argoSmartRouting: pulumi.decodeInput(
        map['argoSmartRouting'],
        pulumi.decodeBool,
      ),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      dns: pulumi.decodeObjectInput(
        map['dns'],
        GetSpectrumApplicationsResultDns.fromMap,
      ),
      edgeIps: pulumi.decodeObjectInput(
        map['edgeIps'],
        GetSpectrumApplicationsResultEdgeIps.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipFirewall: pulumi.decodeInput(map['ipFirewall'], pulumi.decodeBool),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      originDirects: pulumi.decodeInput(
        map['originDirects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      originDns: pulumi.decodeObjectInput(
        map['originDns'],
        GetSpectrumApplicationsResultOriginDns.fromMap,
      ),
      originPort: pulumi.decodeInput(map['originPort'], (value) => value),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      proxyProtocol: pulumi.decodeInput(
        map['proxyProtocol'],
        pulumi.decodeString,
      ),
      tls: pulumi.decodeInput(map['tls'], pulumi.decodeString),
      trafficType: pulumi.decodeInput(map['trafficType'], pulumi.decodeString),
    );
  }
}
