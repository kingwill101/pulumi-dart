// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The specification for redirecting traffic.
class const HttpRouteRedirectResponseNetworkservicesV1beta1({
  /// The host that will be used in the redirect response instead of the one that was supplied in the request.
  required final pulumi.Input<String> hostRedirect,

  /// If set to true, the URL scheme in the redirected request is set to https. If set to false, the URL scheme of the redirected request will remain the same as that of the request. The default is set to false.
  required final pulumi.Input<bool> httpsRedirect,

  /// The path that will be used in the redirect response instead of the one that was supplied in the request. path_redirect can not be supplied together with prefix_redirect. Supply one alone or neither. If neither is supplied, the path of the original request will be used for the redirect.
  required final pulumi.Input<String> pathRedirect,

  /// The port that will be used in the redirected request instead of the one that was supplied in the request.
  required final pulumi.Input<int> portRedirect,

  /// Indicates that during redirection, the matched prefix (or path) should be swapped with this value. This option allows URLs be dynamically created based on the request.
  required final pulumi.Input<String> prefixRewrite,

  /// The HTTP Status code to use for the redirect.
  required final pulumi.Input<String> responseCode,

  /// if set to true, any accompanying query portion of the original URL is removed prior to redirecting the request. If set to false, the query portion of the original URL is retained. The default is set to false.
  required final pulumi.Input<bool> stripQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostRedirect': hostRedirect,
      'httpsRedirect': httpsRedirect,
      'pathRedirect': pathRedirect,
      'portRedirect': portRedirect,
      'prefixRewrite': prefixRewrite,
      'responseCode': responseCode,
      'stripQuery': stripQuery,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostRedirect: pulumi.decodeInput(
        map['hostRedirect'],
        pulumi.decodeString,
      ),
      httpsRedirect: pulumi.decodeInput(
        map['httpsRedirect'],
        pulumi.decodeBool,
      ),
      pathRedirect: pulumi.decodeInput(
        map['pathRedirect'],
        pulumi.decodeString,
      ),
      portRedirect: pulumi.decodeInput(map['portRedirect'], pulumi.decodeInt),
      prefixRewrite: pulumi.decodeInput(
        map['prefixRewrite'],
        pulumi.decodeString,
      ),
      responseCode: pulumi.decodeInput(
        map['responseCode'],
        pulumi.decodeString,
      ),
      stripQuery: pulumi.decodeInput(map['stripQuery'], pulumi.decodeBool),
    );
  }
}
