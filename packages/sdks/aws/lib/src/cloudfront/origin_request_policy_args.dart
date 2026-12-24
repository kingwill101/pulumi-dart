// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'origin_request_policy_cookies_config.dart';
import 'origin_request_policy_headers_config.dart';
import 'origin_request_policy_query_strings_config.dart';

/// {@template pulumi_cloudfront_origin_request_policy_origin_request_policy_args_doc}
/// The set of arguments for OriginRequestPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_origin_request_policy_origin_request_policy_args_doc}
class const OriginRequestPolicyArgs({
  /// Comment to describe the origin request policy.
  final pulumi.Input<String?>? comment,

  /// Object that determines whether any cookies in viewer requests (and if so, which cookies) are included in the origin request key and automatically included in requests that CloudFront sends to the origin. See Cookies Config for more information.
  required final pulumi.Input<OriginRequestPolicyCookiesConfig> cookiesConfig,

  /// Object that determines whether any HTTP headers (and if so, which headers) are included in the origin request key and automatically included in requests that CloudFront sends to the origin. See Headers Config for more information.
  required final pulumi.Input<OriginRequestPolicyHeadersConfig> headersConfig,

  /// Unique name to identify the origin request policy.
  final pulumi.Input<String?>? name,

  /// Object that determines whether any URL query strings in viewer requests (and if so, which query strings) are included in the origin request key and automatically included in requests that CloudFront sends to the origin. See Query String Config for more information.
  required final pulumi.Input<OriginRequestPolicyQueryStringsConfig>
  queryStringsConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'cookiesConfig':
          pulumi.Input.mapInputValue<
            OriginRequestPolicyCookiesConfig,
            Map<String, dynamic>
          >(cookiesConfig, (value) => value.toMap()),
      'headersConfig':
          pulumi.Input.mapInputValue<
            OriginRequestPolicyHeadersConfig,
            Map<String, dynamic>
          >(headersConfig, (value) => value.toMap()),
      'name': ?name,
      'queryStringsConfig':
          pulumi.Input.mapInputValue<
            OriginRequestPolicyQueryStringsConfig,
            Map<String, dynamic>
          >(queryStringsConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      cookiesConfig: pulumi.decodeObjectInput(
        map['cookiesConfig'],
        OriginRequestPolicyCookiesConfig.fromMap,
      ),
      headersConfig: pulumi.decodeObjectInput(
        map['headersConfig'],
        OriginRequestPolicyHeadersConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      queryStringsConfig: pulumi.decodeObjectInput(
        map['queryStringsConfig'],
        OriginRequestPolicyQueryStringsConfig.fromMap,
      ),
    );
  }
}
