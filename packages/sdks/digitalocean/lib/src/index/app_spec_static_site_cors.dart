// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_spec_static_site_cors_allow_origins.dart';

class const AppSpecStaticSiteCors({
  /// Whether browsers should expose the response to the client-side JavaScript code when the request’s credentials mode is `include`. This configures the Access-Control-Allow-Credentials header.
  final pulumi.Input<bool?>? allowCredentials,

  /// The set of allowed HTTP request headers. This configures the Access-Control-Allow-Headers header.
  final pulumi.Input<List<String>?>? allowHeaders,

  /// The set of allowed HTTP methods. This configures the Access-Control-Allow-Methods header.
  final pulumi.Input<List<String>?>? allowMethods,

  /// The set of allowed CORS origins. This configures the Access-Control-Allow-Origin header.
  final pulumi.Input<AppSpecStaticSiteCorsAllowOrigins?>? allowOrigins,

  /// The set of HTTP response headers that browsers are allowed to access. This configures the Access-Control-Expose-Headers header.
  final pulumi.Input<List<String>?>? exposeHeaders,

  /// An optional duration specifying how long browsers can cache the results of a preflight request. This configures the Access-Control-Max-Age header. Example: `5h30m`.
  final pulumi.Input<String?>? maxAge,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCredentials': ?allowCredentials,
      'allowHeaders': ?allowHeaders,
      'allowMethods': ?allowMethods,
      'allowOrigins':
          ?pulumi.Input.mapOptionalInputValue<
            AppSpecStaticSiteCorsAllowOrigins,
            Map<String, dynamic>
          >(allowOrigins, (value) => value.toMap()),
      'exposeHeaders': ?exposeHeaders,
      'maxAge': ?maxAge,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCredentials: pulumi.decodeOptionalInput(
        map['allowCredentials'],
        pulumi.decodeBool,
      ),
      allowHeaders: pulumi.decodeOptionalInput(
        map['allowHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowMethods: pulumi.decodeOptionalInput(
        map['allowMethods'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      allowOrigins: pulumi.decodeOptionalObjectInput(
        map['allowOrigins'],
        AppSpecStaticSiteCorsAllowOrigins.fromMap,
      ),
      exposeHeaders: pulumi.decodeOptionalInput(
        map['exposeHeaders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeString),
    );
  }
}
