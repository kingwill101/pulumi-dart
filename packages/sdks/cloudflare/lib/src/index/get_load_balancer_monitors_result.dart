// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLoadBalancerMonitorsResult({
  /// Do not validate the certificate when monitor use HTTPS. This parameter is currently only valid for HTTP and HTTPS monitors.
  required final pulumi.Input<bool> allowInsecure,

  /// To be marked unhealthy the monitored origin must fail this healthcheck N consecutive times.
  required final pulumi.Input<int> consecutiveDown,

  /// To be marked healthy the monitored origin must pass this healthcheck N consecutive times.
  required final pulumi.Input<int> consecutiveUp,
  required final pulumi.Input<String> createdOn,

  /// Object description.
  required final pulumi.Input<String> description,

  /// A case-insensitive sub-string to look for in the response body. If this string is not found, the origin will be marked as unhealthy. This parameter is only valid for HTTP and HTTPS monitors.
  required final pulumi.Input<String> expectedBody,

  /// The expected HTTP response code or code range of the health check. This parameter is only valid for HTTP and HTTPS monitors.
  required final pulumi.Input<String> expectedCodes,

  /// Follow redirects if returned by the origin. This parameter is only valid for HTTP and HTTPS monitors.
  required final pulumi.Input<bool> followRedirects,

  /// The HTTP request headers to send in the health check. It is recommended you set a Host header by default. The User-Agent header cannot be overridden. This parameter is only valid for HTTP and HTTPS monitors.
  required final pulumi.Input<Map<String, List<String>>> header,
  required final pulumi.Input<String> id,

  /// The interval between each health check. Shorter intervals may improve failover time, but will increase load on the origins as we check from multiple locations.
  required final pulumi.Input<int> interval,

  /// The method to use for the health check. This defaults to 'GET' for HTTP/HTTPS based checks and 'connection_established' for TCP based health checks.
  required final pulumi.Input<String> method,
  required final pulumi.Input<String> modifiedOn,

  /// The endpoint path you want to conduct a health check against. This parameter is only valid for HTTP and HTTPS monitors.
  required final pulumi.Input<String> path,

  /// The port number to connect to for the health check. Required for TCP, UDP, and SMTP checks. HTTP and HTTPS checks should only define the port when using a non-standard port (HTTP: default 80, HTTPS: default 443).
  required final pulumi.Input<int> port,

  /// Assign this monitor to emulate the specified zone while probing. This parameter is only valid for HTTP and HTTPS monitors.
  required final pulumi.Input<String> probeZone,

  /// The number of retries to attempt in case of a timeout before marking the origin as unhealthy. Retries are attempted immediately.
  required final pulumi.Input<int> retries,

  /// The timeout (in seconds) before marking the health check as failed.
  required final pulumi.Input<int> timeout,

  /// The protocol to use for the health check. Currently supported protocols are 'HTTP','HTTPS', 'TCP', 'ICMP-PING', 'UDP-ICMP', and 'SMTP'.
  /// Available values: "http", "https", "tcp", "udp*icmp", "icmp*ping", "smtp".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecure': allowInsecure,
      'consecutiveDown': consecutiveDown,
      'consecutiveUp': consecutiveUp,
      'createdOn': createdOn,
      'description': description,
      'expectedBody': expectedBody,
      'expectedCodes': expectedCodes,
      'followRedirects': followRedirects,
      'header': header,
      'id': id,
      'interval': interval,
      'method': method,
      'modifiedOn': modifiedOn,
      'path': path,
      'port': port,
      'probeZone': probeZone,
      'retries': retries,
      'timeout': timeout,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecure: pulumi.decodeInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      consecutiveDown: pulumi.decodeInput(
        map['consecutiveDown'],
        pulumi.decodeInt,
      ),
      consecutiveUp: pulumi.decodeInput(map['consecutiveUp'], pulumi.decodeInt),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expectedBody: pulumi.decodeInput(
        map['expectedBody'],
        pulumi.decodeString,
      ),
      expectedCodes: pulumi.decodeInput(
        map['expectedCodes'],
        pulumi.decodeString,
      ),
      followRedirects: pulumi.decodeInput(
        map['followRedirects'],
        pulumi.decodeBool,
      ),
      header: pulumi.decodeInput(
        map['header'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      probeZone: pulumi.decodeInput(map['probeZone'], pulumi.decodeString),
      retries: pulumi.decodeInput(map['retries'], pulumi.decodeInt),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
