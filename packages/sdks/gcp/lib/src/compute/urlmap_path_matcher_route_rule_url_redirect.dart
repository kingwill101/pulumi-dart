// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const URLMapPathMatcherRouteRuleUrlRedirect({
  /// The host that will be used in the redirect response instead of the one that was
  /// supplied in the request. The value must be between 1 and 255 characters.
  final pulumi.Input<String?>? hostRedirect,

  /// If set to true, the URL scheme in the redirected request is set to https. If set
  /// to false, the URL scheme of the redirected request will remain the same as that
  /// of the request. This must only be set for UrlMaps used in TargetHttpProxys.
  /// Setting this true for TargetHttpsProxy is not permitted. Defaults to false.
  final pulumi.Input<bool?>? httpsRedirect,

  /// The path that will be used in the redirect response instead of the one that was
  /// supplied in the request. Only one of pathRedirect or prefixRedirect must be
  /// specified. The value must be between 1 and 1024 characters.
  final pulumi.Input<String?>? pathRedirect,

  /// The prefix that replaces the prefixMatch specified in the HttpRouteRuleMatch,
  /// retaining the remaining portion of the URL before redirecting the request.
  final pulumi.Input<String?>? prefixRedirect,

  /// The HTTP Status code to use for this RedirectAction. Supported values are:
  /// * MOVED_PERMANENTLY_DEFAULT, which is the default value and corresponds to 301.
  /// * FOUND, which corresponds to 302.
  /// * SEE_OTHER which corresponds to 303.
  /// * TEMPORARY_REDIRECT, which corresponds to 307. In this case, the request method will be retained.
  /// * PERMANENT_REDIRECT, which corresponds to 308. In this case, the request method will be retained.
  final pulumi.Input<String?>? redirectResponseCode,

  /// If set to true, any accompanying query portion of the original URL is removed
  /// prior to redirecting the request. If set to false, the query portion of the
  /// original URL is retained. Defaults to false.
  final pulumi.Input<bool?>? stripQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostRedirect': ?hostRedirect,
      'httpsRedirect': ?httpsRedirect,
      'pathRedirect': ?pathRedirect,
      'prefixRedirect': ?prefixRedirect,
      'redirectResponseCode': ?redirectResponseCode,
      'stripQuery': ?stripQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostRedirect: pulumi.decodeOptionalInput(
        map['hostRedirect'],
        pulumi.decodeString,
      ),
      httpsRedirect: pulumi.decodeOptionalInput(
        map['httpsRedirect'],
        pulumi.decodeBool,
      ),
      pathRedirect: pulumi.decodeOptionalInput(
        map['pathRedirect'],
        pulumi.decodeString,
      ),
      prefixRedirect: pulumi.decodeOptionalInput(
        map['prefixRedirect'],
        pulumi.decodeString,
      ),
      redirectResponseCode: pulumi.decodeOptionalInput(
        map['redirectResponseCode'],
        pulumi.decodeString,
      ),
      stripQuery: pulumi.decodeOptionalInput(
        map['stripQuery'],
        pulumi.decodeBool,
      ),
    );
  }
}
