// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLoadBalancerMonitor.
class const GetLoadBalancerMonitorResult({
  /// Identifier.
  final String? accountId,

  /// Do not validate the certificate when monitor use HTTPS. This parameter is currently only valid for HTTP and HTTPS monitors.
  final bool? allowInsecure,

  /// To be marked unhealthy the monitored origin must fail this healthcheck N consecutive times.
  final int? consecutiveDown,

  /// To be marked healthy the monitored origin must pass this healthcheck N consecutive times.
  final int? consecutiveUp,
  final String? createdOn,

  /// Object description.
  final String? description,

  /// A case-insensitive sub-string to look for in the response body. If this string is not found, the origin will be marked as unhealthy. This parameter is only valid for HTTP and HTTPS monitors.
  final String? expectedBody,

  /// The expected HTTP response code or code range of the health check. This parameter is only valid for HTTP and HTTPS monitors.
  final String? expectedCodes,

  /// Follow redirects if returned by the origin. This parameter is only valid for HTTP and HTTPS monitors.
  final bool? followRedirects,

  /// The HTTP request headers to send in the health check. It is recommended you set a Host header by default. The User-Agent header cannot be overridden. This parameter is only valid for HTTP and HTTPS monitors.
  final Map<String, List<String>>? header,

  /// The ID of this resource.
  final String? id,

  /// The interval between each health check. Shorter intervals may improve failover time, but will increase load on the origins as we check from multiple locations.
  final int? interval,

  /// The method to use for the health check. This defaults to 'GET' for HTTP/HTTPS based checks and 'connection_established' for TCP based health checks.
  final String? method,
  final String? modifiedOn,
  final String? monitorId,

  /// The endpoint path you want to conduct a health check against. This parameter is only valid for HTTP and HTTPS monitors.
  final String? path,

  /// The port number to connect to for the health check. Required for TCP, UDP, and SMTP checks. HTTP and HTTPS checks should only define the port when using a non-standard port (HTTP: default 80, HTTPS: default 443).
  final int? port,

  /// Assign this monitor to emulate the specified zone while probing. This parameter is only valid for HTTP and HTTPS monitors.
  final String? probeZone,

  /// The number of retries to attempt in case of a timeout before marking the origin as unhealthy. Retries are attempted immediately.
  final int? retries,

  /// The timeout (in seconds) before marking the health check as failed.
  final int? timeout,

  /// The protocol to use for the health check. Currently supported protocols are 'HTTP','HTTPS', 'TCP', 'ICMP-PING', 'UDP-ICMP', and 'SMTP'.
  /// Available values: "http", "https", "tcp", "udp*icmp", "icmp*ping", "smtp".
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'allowInsecure': ?allowInsecure,
      'consecutiveDown': ?consecutiveDown,
      'consecutiveUp': ?consecutiveUp,
      'createdOn': ?createdOn,
      'description': ?description,
      'expectedBody': ?expectedBody,
      'expectedCodes': ?expectedCodes,
      'followRedirects': ?followRedirects,
      'header': ?header,
      'id': ?id,
      'interval': ?interval,
      'method': ?method,
      'modifiedOn': ?modifiedOn,
      'monitorId': ?monitorId,
      'path': ?path,
      'port': ?port,
      'probeZone': ?probeZone,
      'retries': ?retries,
      'timeout': ?timeout,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      allowInsecure: pulumi.decodeOptional(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      consecutiveDown: pulumi.decodeOptional(
        map['consecutiveDown'],
        pulumi.decodeInt,
      ),
      consecutiveUp: pulumi.decodeOptional(
        map['consecutiveUp'],
        pulumi.decodeInt,
      ),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      expectedBody: pulumi.decodeOptional(
        map['expectedBody'],
        pulumi.decodeString,
      ),
      expectedCodes: pulumi.decodeOptional(
        map['expectedCodes'],
        pulumi.decodeString,
      ),
      followRedirects: pulumi.decodeOptional(
        map['followRedirects'],
        pulumi.decodeBool,
      ),
      header: pulumi.decodeOptional(
        map['header'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interval: pulumi.decodeOptional(map['interval'], pulumi.decodeInt),
      method: pulumi.decodeOptional(map['method'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      monitorId: pulumi.decodeOptional(map['monitorId'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
      probeZone: pulumi.decodeOptional(map['probeZone'], pulumi.decodeString),
      retries: pulumi.decodeOptional(map['retries'], pulumi.decodeInt),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
