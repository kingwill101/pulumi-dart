// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_headers_policy_security_headers_config_content_security_policy.dart';
import 'response_headers_policy_security_headers_config_content_type_options.dart';
import 'response_headers_policy_security_headers_config_frame_options.dart';
import 'response_headers_policy_security_headers_config_referrer_policy.dart';
import 'response_headers_policy_security_headers_config_strict_transport_security.dart';
import 'response_headers_policy_security_headers_config_xss_protection.dart';

class const ResponseHeadersPolicySecurityHeadersConfig({
  /// The policy directives and their values that CloudFront includes as values for the `Content-Security-Policy` HTTP response header. See Content Security Policy for more information.
  final pulumi.Input<
    ResponseHeadersPolicySecurityHeadersConfigContentSecurityPolicy?
  >?
  contentSecurityPolicy,

  /// Determines whether CloudFront includes the `X-Content-Type-Options` HTTP response header with its value set to `nosniff`. See Content Type Options for more information.
  final pulumi.Input<
    ResponseHeadersPolicySecurityHeadersConfigContentTypeOptions?
  >?
  contentTypeOptions,

  /// Determines whether CloudFront includes the `X-Frame-Options` HTTP response header and the header’s value. See Frame Options for more information.
  final pulumi.Input<ResponseHeadersPolicySecurityHeadersConfigFrameOptions?>?
  frameOptions,

  /// Determines whether CloudFront includes the `Referrer-Policy` HTTP response header and the header’s value. See Referrer Policy for more information.
  final pulumi.Input<ResponseHeadersPolicySecurityHeadersConfigReferrerPolicy?>?
  referrerPolicy,

  /// Determines whether CloudFront includes the `Strict-Transport-Security` HTTP response header and the header’s value. See Strict Transport Security for more information.
  final pulumi.Input<
    ResponseHeadersPolicySecurityHeadersConfigStrictTransportSecurity?
  >?
  strictTransportSecurity,

  /// Determine whether CloudFront includes the `X-XSS-Protection` HTTP response header and the header’s value. See XSS Protection for more information.
  final pulumi.Input<ResponseHeadersPolicySecurityHeadersConfigXssProtection?>?
  xssProtection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentSecurityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResponseHeadersPolicySecurityHeadersConfigContentSecurityPolicy,
            Map<String, dynamic>
          >(contentSecurityPolicy, (value) => value.toMap()),
      'contentTypeOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResponseHeadersPolicySecurityHeadersConfigContentTypeOptions,
            Map<String, dynamic>
          >(contentTypeOptions, (value) => value.toMap()),
      'frameOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ResponseHeadersPolicySecurityHeadersConfigFrameOptions,
            Map<String, dynamic>
          >(frameOptions, (value) => value.toMap()),
      'referrerPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ResponseHeadersPolicySecurityHeadersConfigReferrerPolicy,
            Map<String, dynamic>
          >(referrerPolicy, (value) => value.toMap()),
      'strictTransportSecurity':
          ?pulumi.Input.mapOptionalInputValue<
            ResponseHeadersPolicySecurityHeadersConfigStrictTransportSecurity,
            Map<String, dynamic>
          >(strictTransportSecurity, (value) => value.toMap()),
      'xssProtection':
          ?pulumi.Input.mapOptionalInputValue<
            ResponseHeadersPolicySecurityHeadersConfigXssProtection,
            Map<String, dynamic>
          >(xssProtection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentSecurityPolicy: pulumi.decodeOptionalObjectInput(
        map['contentSecurityPolicy'],
        ResponseHeadersPolicySecurityHeadersConfigContentSecurityPolicy.fromMap,
      ),
      contentTypeOptions: pulumi.decodeOptionalObjectInput(
        map['contentTypeOptions'],
        ResponseHeadersPolicySecurityHeadersConfigContentTypeOptions.fromMap,
      ),
      frameOptions: pulumi.decodeOptionalObjectInput(
        map['frameOptions'],
        ResponseHeadersPolicySecurityHeadersConfigFrameOptions.fromMap,
      ),
      referrerPolicy: pulumi.decodeOptionalObjectInput(
        map['referrerPolicy'],
        ResponseHeadersPolicySecurityHeadersConfigReferrerPolicy.fromMap,
      ),
      strictTransportSecurity: pulumi.decodeOptionalObjectInput(
        map['strictTransportSecurity'],
        ResponseHeadersPolicySecurityHeadersConfigStrictTransportSecurity
            .fromMap,
      ),
      xssProtection: pulumi.decodeOptionalObjectInput(
        map['xssProtection'],
        ResponseHeadersPolicySecurityHeadersConfigXssProtection.fromMap,
      ),
    );
  }
}
