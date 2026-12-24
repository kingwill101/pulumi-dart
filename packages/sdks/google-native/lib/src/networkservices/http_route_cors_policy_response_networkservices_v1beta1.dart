// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Specification for allowing client side cross-origin requests.
class const HttpRouteCorsPolicyResponseNetworkservicesV1beta1({
  /// In response to a preflight request, setting this to true indicates that the actual request can include user credentials. This translates to the Access-Control-Allow-Credentials header. Default value is false.
  required final pulumi.Input<bool> allowCredentials,

  /// Specifies the content for Access-Control-Allow-Headers header.
  required final pulumi.Input<List<String>> allowHeaders,

  /// Specifies the content for Access-Control-Allow-Methods header.
  required final pulumi.Input<List<String>> allowMethods,

  /// Specifies the regular expression patterns that match allowed origins. For regular expression grammar, please see https://github.com/google/re2/wiki/Syntax.
  required final pulumi.Input<List<String>> allowOriginRegexes,

  /// Specifies the list of origins that will be allowed to do CORS requests. An origin is allowed if it matches either an item in allow_origins or an item in allow_origin_regexes.
  required final pulumi.Input<List<String>> allowOrigins,

  /// If true, the CORS policy is disabled. The default value is false, which indicates that the CORS policy is in effect.
  required final pulumi.Input<bool> disabled,

  /// Specifies the content for Access-Control-Expose-Headers header.
  required final pulumi.Input<List<String>> exposeHeaders,

  /// Specifies how long result of a preflight request can be cached in seconds. This translates to the Access-Control-Max-Age header.
  required final pulumi.Input<String> maxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCredentials': allowCredentials,
      'allowHeaders': allowHeaders,
      'allowMethods': allowMethods,
      'allowOriginRegexes': allowOriginRegexes,
      'allowOrigins': allowOrigins,
      'disabled': disabled,
      'exposeHeaders': exposeHeaders,
      'maxAge': maxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCredentials: pulumi.decodeInput(
        map['allowCredentials'],
        pulumi.decodeBool,
      ),
      allowHeaders: pulumi.decodeInput(
        map['allowHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowMethods: pulumi.decodeInput(
        map['allowMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowOriginRegexes: pulumi.decodeInput(
        map['allowOriginRegexes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowOrigins: pulumi.decodeInput(
        map['allowOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      exposeHeaders: pulumi.decodeInput(
        map['exposeHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAge: pulumi.decodeInput(map['maxAge'], pulumi.decodeString),
    );
  }
}
