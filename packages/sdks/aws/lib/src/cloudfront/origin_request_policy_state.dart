// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_request_policy_cookies_config.dart';
import 'origin_request_policy_headers_config.dart';
import 'origin_request_policy_query_strings_config.dart';

/// Input properties used for looking up and filtering OriginRequestPolicy resources.
class const OriginRequestPolicyState({
  /// The origin request policy ARN.
  final pulumi.Input<String?>? arn,

  /// Comment to describe the origin request policy.
  final pulumi.Input<String?>? comment,

  /// Object that determines whether any cookies in viewer requests (and if so, which cookies) are included in the origin request key and automatically included in requests that CloudFront sends to the origin. See Cookies Config for more information.
  final pulumi.Input<OriginRequestPolicyCookiesConfig?>? cookiesConfig,

  /// The current version of the origin request policy.
  final pulumi.Input<String?>? etag,

  /// Object that determines whether any HTTP headers (and if so, which headers) are included in the origin request key and automatically included in requests that CloudFront sends to the origin. See Headers Config for more information.
  final pulumi.Input<OriginRequestPolicyHeadersConfig?>? headersConfig,

  /// Unique name to identify the origin request policy.
  final pulumi.Input<String?>? name,

  /// Object that determines whether any URL query strings in viewer requests (and if so, which query strings) are included in the origin request key and automatically included in requests that CloudFront sends to the origin. See Query String Config for more information.
  final pulumi.Input<OriginRequestPolicyQueryStringsConfig?>?
  queryStringsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'comment': ?comment,
      'cookiesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            OriginRequestPolicyCookiesConfig,
            Map<String, dynamic>
          >(cookiesConfig, (value) => value.toMap()),
      'etag': ?etag,
      'headersConfig':
          ?pulumi.Input.mapOptionalInputValue<
            OriginRequestPolicyHeadersConfig,
            Map<String, dynamic>
          >(headersConfig, (value) => value.toMap()),
      'name': ?name,
      'queryStringsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            OriginRequestPolicyQueryStringsConfig,
            Map<String, dynamic>
          >(queryStringsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      cookiesConfig: pulumi.decodeOptionalObjectInput(
        map['cookiesConfig'],
        OriginRequestPolicyCookiesConfig.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      headersConfig: pulumi.decodeOptionalObjectInput(
        map['headersConfig'],
        OriginRequestPolicyHeadersConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryStringsConfig: pulumi.decodeOptionalObjectInput(
        map['queryStringsConfig'],
        OriginRequestPolicyQueryStringsConfig.fromMap,
      ),
    );
  }
}
