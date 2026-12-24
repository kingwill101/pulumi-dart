// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'urlmap_test_header.dart';

class const URLMapTest({
  /// Description of this test case.
  final pulumi.Input<String?>? description,

  /// The expected output URL evaluated by the load balancer containing the scheme, host, path and query parameters.
  /// For rules that forward requests to backends, the test passes only when expectedOutputUrl matches the request forwarded by the load balancer to backends. For rules with urlRewrite, the test verifies that the forwarded request matches hostRewrite and pathPrefixRewrite in the urlRewrite action. When service is specified, expectedOutputUrl`s scheme is ignored.
  /// For rules with urlRedirect, the test passes only if expectedOutputUrl matches the URL in the load balancer's redirect response. If urlRedirect specifies httpsRedirect, the test passes only if the scheme in expectedOutputUrl is also set to HTTPS. If urlRedirect specifies stripQuery, the test passes only if expectedOutputUrl does not contain any query parameters.
  /// expectedOutputUrl is optional when service is specified.
  final pulumi.Input<String?>? expectedOutputUrl,

  /// For rules with urlRedirect, the test passes only if expectedRedirectResponseCode matches the HTTP status code in load balancer's redirect response.
  /// expectedRedirectResponseCode cannot be set when service is set.
  final pulumi.Input<int?>? expectedRedirectResponseCode,

  /// HTTP headers for this request.
  /// Structure is documented below.
  final pulumi.Input<List<URLMapTestHeader>?>? headers,

  /// Host portion of the URL.
  required final pulumi.Input<String> host,

  /// Path portion of the URL.
  required final pulumi.Input<String> path,

  /// The backend service or backend bucket link that should be matched by this test.
  final pulumi.Input<String?>? service,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'expectedOutputUrl': ?expectedOutputUrl,
      'expectedRedirectResponseCode': ?expectedRedirectResponseCode,
      'headers':
          ?pulumi.Input.mapOptionalInputValue<
            List<URLMapTestHeader>,
            List<Map<String, dynamic>>
          >(
            headers,
            (value) =>
                pulumi.Input.encodeList<URLMapTestHeader, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'host': host,
      'path': path,
      'service': ?service,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expectedOutputUrl: pulumi.decodeOptionalInput(
        map['expectedOutputUrl'],
        pulumi.decodeString,
      ),
      expectedRedirectResponseCode: pulumi.decodeOptionalInput(
        map['expectedRedirectResponseCode'],
        pulumi.decodeInt,
      ),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeObjectList(value, URLMapTestHeader.fromMap),
      ),
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
    );
  }
}
