// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LoadBalancerMonitor resources.
class const LoadBalancerMonitorState({
  /// Identifier.
  final pulumi.Input<String?>? accountId,

  /// Do not validate the certificate when monitor use HTTPS. This parameter is currently only valid for HTTP and HTTPS monitors.
  final pulumi.Input<bool?>? allowInsecure,

  /// To be marked unhealthy the monitored origin must fail this healthcheck N consecutive times.
  final pulumi.Input<int?>? consecutiveDown,

  /// To be marked healthy the monitored origin must pass this healthcheck N consecutive times.
  final pulumi.Input<int?>? consecutiveUp,
  final pulumi.Input<String?>? createdOn,

  /// Object description.
  final pulumi.Input<String?>? description,

  /// A case-insensitive sub-string to look for in the response body. If this string is not found, the origin will be marked as unhealthy. This parameter is only valid for HTTP and HTTPS monitors.
  final pulumi.Input<String?>? expectedBody,

  /// The expected HTTP response code or code range of the health check. This parameter is only valid for HTTP and HTTPS monitors.
  final pulumi.Input<String?>? expectedCodes,

  /// Follow redirects if returned by the origin. This parameter is only valid for HTTP and HTTPS monitors.
  final pulumi.Input<bool?>? followRedirects,

  /// The HTTP request headers to send in the health check. It is recommended you set a Host header by default. The User-Agent header cannot be overridden. This parameter is only valid for HTTP and HTTPS monitors.
  final pulumi.Input<Map<String, List<String>>?>? header,

  /// The interval between each health check. Shorter intervals may improve failover time, but will increase load on the origins as we check from multiple locations.
  final pulumi.Input<int?>? interval,

  /// The method to use for the health check. This defaults to 'GET' for HTTP/HTTPS based checks and 'connection_established' for TCP based health checks.
  final pulumi.Input<String?>? method,
  final pulumi.Input<String?>? modifiedOn,

  /// The endpoint path you want to conduct a health check against. This parameter is only valid for HTTP and HTTPS monitors.
  final pulumi.Input<String?>? path,

  /// The port number to connect to for the health check. Required for TCP, UDP, and SMTP checks. HTTP and HTTPS checks should only define the port when using a non-standard port (HTTP: default 80, HTTPS: default 443).
  final pulumi.Input<int?>? port,

  /// Assign this monitor to emulate the specified zone while probing. This parameter is only valid for HTTP and HTTPS monitors.
  final pulumi.Input<String?>? probeZone,

  /// The number of retries to attempt in case of a timeout before marking the origin as unhealthy. Retries are attempted immediately.
  final pulumi.Input<int?>? retries,

  /// The timeout (in seconds) before marking the health check as failed.
  final pulumi.Input<int?>? timeout,

  /// The protocol to use for the health check. Currently supported protocols are 'HTTP','HTTPS', 'TCP', 'ICMP-PING', 'UDP-ICMP', and 'SMTP'.
  /// Available values: "http", "https", "tcp", "udp*icmp", "icmp*ping", "smtp".
  final pulumi.Input<String?>? type,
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
      'interval': ?interval,
      'method': ?method,
      'modifiedOn': ?modifiedOn,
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
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      allowInsecure: pulumi.decodeOptionalInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      consecutiveDown: pulumi.decodeOptionalInput(
        map['consecutiveDown'],
        pulumi.decodeInt,
      ),
      consecutiveUp: pulumi.decodeOptionalInput(
        map['consecutiveUp'],
        pulumi.decodeInt,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expectedBody: pulumi.decodeOptionalInput(
        map['expectedBody'],
        pulumi.decodeString,
      ),
      expectedCodes: pulumi.decodeOptionalInput(
        map['expectedCodes'],
        pulumi.decodeString,
      ),
      followRedirects: pulumi.decodeOptionalInput(
        map['followRedirects'],
        pulumi.decodeBool,
      ),
      header: pulumi.decodeOptionalInput(
        map['header'],
        (value) => pulumi.decodeMap(
          value,
          (value) => pulumi.decodeList(value, pulumi.decodeString),
        ),
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      probeZone: pulumi.decodeOptionalInput(
        map['probeZone'],
        pulumi.decodeString,
      ),
      retries: pulumi.decodeOptionalInput(map['retries'], pulumi.decodeInt),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
