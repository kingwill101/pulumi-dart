// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'response_headers_policy_cors_config_access_control_allow_headers.dart';
import 'response_headers_policy_cors_config_access_control_allow_methods.dart';
import 'response_headers_policy_cors_config_access_control_allow_origins.dart';
import 'response_headers_policy_cors_config_access_control_expose_headers.dart';

class const ResponseHeadersPolicyCorsConfig({
  /// A Boolean value that CloudFront uses as the value for the `Access-Control-Allow-Credentials` HTTP response header.
  required final pulumi.Input<bool> accessControlAllowCredentials,

  /// Object that contains an attribute `items` that contains a list of HTTP header names that CloudFront includes as values for the `Access-Control-Allow-Headers` HTTP response header.
  required final pulumi.Input<
    ResponseHeadersPolicyCorsConfigAccessControlAllowHeaders
  >
  accessControlAllowHeaders,

  /// Object that contains an attribute `items` that contains a list of HTTP methods that CloudFront includes as values for the `Access-Control-Allow-Methods` HTTP response header. Valid values: `GET` | `POST` | `OPTIONS` | `PUT` | `DELETE` | `HEAD` | `ALL`
  required final pulumi.Input<
    ResponseHeadersPolicyCorsConfigAccessControlAllowMethods
  >
  accessControlAllowMethods,

  /// Object that contains an attribute `items` that contains a list of origins that CloudFront can use as the value for the `Access-Control-Allow-Origin` HTTP response header.
  required final pulumi.Input<
    ResponseHeadersPolicyCorsConfigAccessControlAllowOrigins
  >
  accessControlAllowOrigins,

  /// Object that contains an attribute `items` that contains a list of HTTP headers that CloudFront includes as values for the `Access-Control-Expose-Headers` HTTP response header.
  final pulumi.Input<
    ResponseHeadersPolicyCorsConfigAccessControlExposeHeaders?
  >?
  accessControlExposeHeaders,

  /// A number that CloudFront uses as the value for the `Access-Control-Max-Age` HTTP response header.
  final pulumi.Input<int?>? accessControlMaxAgeSec,

  /// A Boolean value that determines how CloudFront behaves for the HTTP response header.
  required final pulumi.Input<bool> originOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlAllowCredentials': accessControlAllowCredentials,
      'accessControlAllowHeaders':
          pulumi.Input.mapInputValue<
            ResponseHeadersPolicyCorsConfigAccessControlAllowHeaders,
            Map<String, dynamic>
          >(accessControlAllowHeaders, (value) => value.toMap()),
      'accessControlAllowMethods':
          pulumi.Input.mapInputValue<
            ResponseHeadersPolicyCorsConfigAccessControlAllowMethods,
            Map<String, dynamic>
          >(accessControlAllowMethods, (value) => value.toMap()),
      'accessControlAllowOrigins':
          pulumi.Input.mapInputValue<
            ResponseHeadersPolicyCorsConfigAccessControlAllowOrigins,
            Map<String, dynamic>
          >(accessControlAllowOrigins, (value) => value.toMap()),
      'accessControlExposeHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            ResponseHeadersPolicyCorsConfigAccessControlExposeHeaders,
            Map<String, dynamic>
          >(accessControlExposeHeaders, (value) => value.toMap()),
      'accessControlMaxAgeSec': ?accessControlMaxAgeSec,
      'originOverride': originOverride,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlAllowCredentials: pulumi.decodeInput(
        map['accessControlAllowCredentials'],
        pulumi.decodeBool,
      ),
      accessControlAllowHeaders: pulumi.decodeObjectInput(
        map['accessControlAllowHeaders'],
        ResponseHeadersPolicyCorsConfigAccessControlAllowHeaders.fromMap,
      ),
      accessControlAllowMethods: pulumi.decodeObjectInput(
        map['accessControlAllowMethods'],
        ResponseHeadersPolicyCorsConfigAccessControlAllowMethods.fromMap,
      ),
      accessControlAllowOrigins: pulumi.decodeObjectInput(
        map['accessControlAllowOrigins'],
        ResponseHeadersPolicyCorsConfigAccessControlAllowOrigins.fromMap,
      ),
      accessControlExposeHeaders: pulumi.decodeOptionalObjectInput(
        map['accessControlExposeHeaders'],
        ResponseHeadersPolicyCorsConfigAccessControlExposeHeaders.fromMap,
      ),
      accessControlMaxAgeSec: pulumi.decodeOptionalInput(
        map['accessControlMaxAgeSec'],
        pulumi.decodeInt,
      ),
      originOverride: pulumi.decodeInput(
        map['originOverride'],
        pulumi.decodeBool,
      ),
    );
  }
}
