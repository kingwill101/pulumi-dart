// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The specification for allowing client-side cross-origin requests. For more information about the W3C recommendation for cross-origin resource sharing (CORS), see Fetch API Living Standard.
class const CorsPolicyResponseComputeBeta({
  /// In response to a preflight request, setting this to true indicates that the actual request can include user credentials. This field translates to the Access-Control-Allow-Credentials header. Default is false.
  required final pulumi.Input<bool> allowCredentials,

  /// Specifies the content for the Access-Control-Allow-Headers header.
  required final pulumi.Input<List<String>> allowHeaders,

  /// Specifies the content for the Access-Control-Allow-Methods header.
  required final pulumi.Input<List<String>> allowMethods,

  /// Specifies a regular expression that matches allowed origins. For more information about the regular expression syntax, see Syntax. An origin is allowed if it matches either an item in allowOrigins or an item in allowOriginRegexes. Regular expressions can only be used when the loadBalancingScheme is set to INTERNAL_SELF_MANAGED.
  required final pulumi.Input<List<String>> allowOriginRegexes,

  /// Specifies the list of origins that is allowed to do CORS requests. An origin is allowed if it matches either an item in allowOrigins or an item in allowOriginRegexes.
  required final pulumi.Input<List<String>> allowOrigins,

  /// If true, the setting specifies the CORS policy is disabled. The default value of false, which indicates that the CORS policy is in effect.
  required final pulumi.Input<bool> disabled,

  /// Specifies the content for the Access-Control-Expose-Headers header.
  required final pulumi.Input<List<String>> exposeHeaders,

  /// Specifies how long results of a preflight request can be cached in seconds. This field translates to the Access-Control-Max-Age header.
  required final pulumi.Input<int> maxAge,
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
      maxAge: pulumi.decodeInput(map['maxAge'], pulumi.decodeInt),
    );
  }
}
