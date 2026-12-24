// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_response_headers_policy_cors_config.dart';
import 'get_response_headers_policy_custom_headers_config.dart';
import 'get_response_headers_policy_remove_headers_config.dart';
import 'get_response_headers_policy_security_headers_config.dart';
import 'get_response_headers_policy_server_timing_headers_config.dart';

/// Result data returned by getResponseHeadersPolicy.
class const GetResponseHeadersPolicyResult({
  /// The response headers policy ARN.
  final String? arn,

  /// Comment to describe the response headers policy. The comment cannot be longer than 128 characters.
  final String? comment,

  /// Configuration for a set of HTTP response headers that are used for Cross-Origin Resource Sharing (CORS). See Cors Config for more information.
  final List<GetResponseHeadersPolicyCorsConfig>? corsConfigs,

  /// Object that contains an attribute `items` that contains a list of Custom Headers. See Custom Header for more information.
  final List<GetResponseHeadersPolicyCustomHeadersConfig>? customHeadersConfigs,

  /// Current version of the response headers policy.
  final String? etag,
  final String? id,
  final String? name,

  /// Object that contains an attribute `items` that contains a list of Remove Headers. See Remove Header for more information.
  final List<GetResponseHeadersPolicyRemoveHeadersConfig>? removeHeadersConfigs,

  /// A configuration for a set of security-related HTTP response headers. See Security Headers Config for more information.
  final List<GetResponseHeadersPolicySecurityHeadersConfig>?
  securityHeadersConfigs,

  /// (Optional) Configuration for enabling the Server-Timing header in HTTP responses sent from CloudFront. See Server Timing Headers Config for more information.
  final List<GetResponseHeadersPolicyServerTimingHeadersConfig>?
  serverTimingHeadersConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'comment': ?comment,
      'corsConfigs': ?switch (corsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResponseHeadersPolicyCorsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'customHeadersConfigs': ?switch (customHeadersConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResponseHeadersPolicyCustomHeadersConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'removeHeadersConfigs': ?switch (removeHeadersConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResponseHeadersPolicyRemoveHeadersConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'securityHeadersConfigs': ?switch (securityHeadersConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResponseHeadersPolicySecurityHeadersConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'serverTimingHeadersConfigs': ?switch (serverTimingHeadersConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetResponseHeadersPolicyServerTimingHeadersConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      corsConfigs: pulumi.decodeOptional(
        map['corsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicyCorsConfig.fromMap,
        ),
      ),
      customHeadersConfigs: pulumi.decodeOptional(
        map['customHeadersConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicyCustomHeadersConfig.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      removeHeadersConfigs: pulumi.decodeOptional(
        map['removeHeadersConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicyRemoveHeadersConfig.fromMap,
        ),
      ),
      securityHeadersConfigs: pulumi.decodeOptional(
        map['securityHeadersConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicySecurityHeadersConfig.fromMap,
        ),
      ),
      serverTimingHeadersConfigs: pulumi.decodeOptional(
        map['serverTimingHeadersConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicyServerTimingHeadersConfig.fromMap,
        ),
      ),
    );
  }
}
