// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_http_target_oauth_token.dart';
import 'job_http_target_oidc_token.dart';

class const JobHttpTarget({
  /// HTTP request body.
  /// A request body is allowed only if the HTTP method is POST, PUT, or PATCH.
  /// It is an error to set body on a job with an incompatible HttpMethod.
  /// A base64-encoded string.
  final pulumi.Input<String?>? body,

  /// This map contains the header field names and values.
  /// Repeated headers are not supported, but a header value can contain commas.
  final pulumi.Input<Map<String, String>?>? headers,

  /// Which HTTP method to use for the request.
  final pulumi.Input<String?>? httpMethod,

  /// Contains information needed for generating an OAuth token.
  /// This type of authorization should be used when sending requests to a GCP endpoint.
  /// Structure is documented below.
  final pulumi.Input<JobHttpTargetOauthToken?>? oauthToken,

  /// Contains information needed for generating an OpenID Connect token.
  /// This type of authorization should be used when sending requests to third party endpoints or Cloud Run.
  /// Structure is documented below.
  final pulumi.Input<JobHttpTargetOidcToken?>? oidcToken,

  /// The full URI path that the request will be sent to.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'body': ?body,
      'headers': ?headers,
      'httpMethod': ?httpMethod,
      'oauthToken':
          ?pulumi.Input.mapOptionalInputValue<
            JobHttpTargetOauthToken,
            Map<String, dynamic>
          >(oauthToken, (value) => value.toMap()),
      'oidcToken':
          ?pulumi.Input.mapOptionalInputValue<
            JobHttpTargetOidcToken,
            Map<String, dynamic>
          >(oidcToken, (value) => value.toMap()),
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      body: pulumi.decodeOptionalInput(map['body'], pulumi.decodeString),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      httpMethod: pulumi.decodeOptionalInput(
        map['httpMethod'],
        pulumi.decodeString,
      ),
      oauthToken: pulumi.decodeOptionalObjectInput(
        map['oauthToken'],
        JobHttpTargetOauthToken.fromMap,
      ),
      oidcToken: pulumi.decodeOptionalObjectInput(
        map['oidcToken'],
        JobHttpTargetOidcToken.fromMap,
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
