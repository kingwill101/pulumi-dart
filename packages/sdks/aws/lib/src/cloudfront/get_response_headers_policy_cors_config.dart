// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_response_headers_policy_cors_config_access_control_allow_header.dart';
import 'get_response_headers_policy_cors_config_access_control_allow_method.dart';
import 'get_response_headers_policy_cors_config_access_control_allow_origin.dart';
import 'get_response_headers_policy_cors_config_access_control_expose_header.dart';

class const GetResponseHeadersPolicyCorsConfig({
  /// A Boolean value that CloudFront uses as the value for the Access-Control-Allow-Credentials HTTP response header.
  required final pulumi.Input<bool> accessControlAllowCredentials,

  /// Object that contains an attribute `items` that contains a list of HTTP header names that CloudFront includes as values for the Access-Control-Allow-Headers HTTP response header.
  required final pulumi.Input<
    List<GetResponseHeadersPolicyCorsConfigAccessControlAllowHeader>
  >
  accessControlAllowHeaders,

  /// Object that contains an attribute `items` that contains a list of HTTP methods that CloudFront includes as values for the Access-Control-Allow-Methods HTTP response header. Valid values: `GET` | `POST` | `OPTIONS` | `PUT` | `DELETE` | `HEAD` | `ALL`
  required final pulumi.Input<
    List<GetResponseHeadersPolicyCorsConfigAccessControlAllowMethod>
  >
  accessControlAllowMethods,

  /// Object that contains an attribute `items` that contains a list of origins that CloudFront can use as the value for the Access-Control-Allow-Origin HTTP response header.
  required final pulumi.Input<
    List<GetResponseHeadersPolicyCorsConfigAccessControlAllowOrigin>
  >
  accessControlAllowOrigins,

  /// Object that contains an attribute `items` that contains a list of HTTP headers that CloudFront includes as values for the Access-Control-Expose-Headers HTTP response header.
  required final pulumi.Input<
    List<GetResponseHeadersPolicyCorsConfigAccessControlExposeHeader>
  >
  accessControlExposeHeaders,

  /// A number that CloudFront uses as the value for the max-age directive in the Strict-Transport-Security HTTP response header.
  required final pulumi.Input<int> accessControlMaxAgeSec,
  required final pulumi.Input<bool> originOverride,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControlAllowCredentials': accessControlAllowCredentials,
      'accessControlAllowHeaders':
          pulumi.Input.mapInputValue<
            List<GetResponseHeadersPolicyCorsConfigAccessControlAllowHeader>,
            List<Map<String, dynamic>>
          >(
            accessControlAllowHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponseHeadersPolicyCorsConfigAccessControlAllowHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'accessControlAllowMethods':
          pulumi.Input.mapInputValue<
            List<GetResponseHeadersPolicyCorsConfigAccessControlAllowMethod>,
            List<Map<String, dynamic>>
          >(
            accessControlAllowMethods,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponseHeadersPolicyCorsConfigAccessControlAllowMethod,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'accessControlAllowOrigins':
          pulumi.Input.mapInputValue<
            List<GetResponseHeadersPolicyCorsConfigAccessControlAllowOrigin>,
            List<Map<String, dynamic>>
          >(
            accessControlAllowOrigins,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponseHeadersPolicyCorsConfigAccessControlAllowOrigin,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'accessControlExposeHeaders':
          pulumi.Input.mapInputValue<
            List<GetResponseHeadersPolicyCorsConfigAccessControlExposeHeader>,
            List<Map<String, dynamic>>
          >(
            accessControlExposeHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  GetResponseHeadersPolicyCorsConfigAccessControlExposeHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'accessControlMaxAgeSec': accessControlMaxAgeSec,
      'originOverride': originOverride,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControlAllowCredentials: pulumi.decodeInput(
        map['accessControlAllowCredentials'],
        pulumi.decodeBool,
      ),
      accessControlAllowHeaders: pulumi.decodeInput(
        map['accessControlAllowHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicyCorsConfigAccessControlAllowHeader.fromMap,
        ),
      ),
      accessControlAllowMethods: pulumi.decodeInput(
        map['accessControlAllowMethods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicyCorsConfigAccessControlAllowMethod.fromMap,
        ),
      ),
      accessControlAllowOrigins: pulumi.decodeInput(
        map['accessControlAllowOrigins'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicyCorsConfigAccessControlAllowOrigin.fromMap,
        ),
      ),
      accessControlExposeHeaders: pulumi.decodeInput(
        map['accessControlExposeHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetResponseHeadersPolicyCorsConfigAccessControlExposeHeader.fromMap,
        ),
      ),
      accessControlMaxAgeSec: pulumi.decodeInput(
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
