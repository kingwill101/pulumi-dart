// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_origin_request_policy_cookies_config.dart';
import 'get_origin_request_policy_headers_config.dart';
import 'get_origin_request_policy_query_strings_config.dart';

/// Result data returned by getOriginRequestPolicy.
class const GetOriginRequestPolicyResult({
  /// The origin request policy ARN.
  final String? arn,

  /// Comment to describe the origin request policy.
  final String? comment,

  /// Object that determines whether any cookies in viewer requests (and if so, which cookies) are included in the origin request key and automatically included in requests that CloudFront sends to the origin. See Cookies Config for more information.
  final List<GetOriginRequestPolicyCookiesConfig>? cookiesConfigs,

  /// Current version of the origin request policy.
  final String? etag,

  /// Object that determines whether any HTTP headers (and if so, which headers) are included in the origin request key and automatically included in requests that CloudFront sends to the origin. See Headers Config for more information.
  final List<GetOriginRequestPolicyHeadersConfig>? headersConfigs,
  final String? id,
  final String? name,

  /// Object that determines whether any URL query strings in viewer requests (and if so, which query strings) are included in the origin request key and automatically included in requests that CloudFront sends to the origin. See Query String Config for more information.
  final List<GetOriginRequestPolicyQueryStringsConfig>? queryStringsConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'comment': ?comment,
      'cookiesConfigs': ?switch (cookiesConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOriginRequestPolicyCookiesConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'etag': ?etag,
      'headersConfigs': ?switch (headersConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOriginRequestPolicyHeadersConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'queryStringsConfigs': ?switch (queryStringsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetOriginRequestPolicyQueryStringsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      cookiesConfigs: pulumi.decodeOptional(
        map['cookiesConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOriginRequestPolicyCookiesConfig.fromMap,
        ),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      headersConfigs: pulumi.decodeOptional(
        map['headersConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOriginRequestPolicyHeadersConfig.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      queryStringsConfigs: pulumi.decodeOptional(
        map['queryStringsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetOriginRequestPolicyQueryStringsConfig.fromMap,
        ),
      ),
    );
  }
}
