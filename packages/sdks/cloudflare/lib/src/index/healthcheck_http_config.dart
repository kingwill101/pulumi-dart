// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HealthcheckHttpConfig({
  /// Do not validate the certificate when the health check uses HTTPS.
  final pulumi.Input<bool?>? allowInsecure,

  /// A case-insensitive sub-string to look for in the response body. If this string is not found, the origin will be marked as unhealthy.
  final pulumi.Input<String?>? expectedBody,

  /// The expected HTTP response codes (e.g. "200") or code ranges (e.g. "2xx" for all codes starting with 2) of the health check.
  final pulumi.Input<List<String>?>? expectedCodes,

  /// Follow redirects if the origin returns a 3xx status code.
  final pulumi.Input<bool?>? followRedirects,

  /// The HTTP request headers to send in the health check. It is recommended you set a Host header by default. The User-Agent header cannot be overridden.
  final pulumi.Input<Map<String, List<String>>?>? header,

  /// The HTTP method to use for the health check.
  /// Available values: "GET", "HEAD".
  final pulumi.Input<String?>? method,

  /// The endpoint path to health check against.
  final pulumi.Input<String?>? path,

  /// Port number to connect to for the health check. Defaults to 80 if type is HTTP or 443 if type is HTTPS.
  final pulumi.Input<int?>? port,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecure': ?allowInsecure,
      'expectedBody': ?expectedBody,
      'expectedCodes': ?expectedCodes,
      'followRedirects': ?followRedirects,
      'header': ?header,
      'method': ?method,
      'path': ?path,
      'port': ?port,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecure: pulumi.decodeOptionalInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      expectedBody: pulumi.decodeOptionalInput(
        map['expectedBody'],
        pulumi.decodeString,
      ),
      expectedCodes: pulumi.decodeOptionalInput(
        map['expectedCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
      method: pulumi.decodeOptionalInput(map['method'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
    );
  }
}
