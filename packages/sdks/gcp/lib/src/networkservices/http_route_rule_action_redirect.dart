// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HttpRouteRuleActionRedirect({
  /// The host that will be used in the redirect response instead of the one that was supplied in the request.
  final pulumi.Input<String?>? hostRedirect,

  /// If set to true, the URL scheme in the redirected request is set to https.
  final pulumi.Input<bool?>? httpsRedirect,

  /// The path that will be used in the redirect response instead of the one that was supplied in the request. pathRedirect can not be supplied together with prefixRedirect. Supply one alone or neither. If neither is supplied, the path of the original request will be used for the redirect.
  final pulumi.Input<String?>? pathRedirect,

  /// The port that will be used in the redirected request instead of the one that was supplied in the request.
  final pulumi.Input<int?>? portRedirect,

  /// Indicates that during redirection, the matched prefix (or path) should be swapped with this value.
  final pulumi.Input<String?>? prefixRewrite,

  /// The HTTP Status code to use for the redirect.
  final pulumi.Input<String?>? responseCode,

  /// If set to true, any accompanying query portion of the original URL is removed prior to redirecting the request.
  final pulumi.Input<bool?>? stripQuery,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostRedirect': ?hostRedirect,
      'httpsRedirect': ?httpsRedirect,
      'pathRedirect': ?pathRedirect,
      'portRedirect': ?portRedirect,
      'prefixRewrite': ?prefixRewrite,
      'responseCode': ?responseCode,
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
      portRedirect: pulumi.decodeOptionalInput(
        map['portRedirect'],
        pulumi.decodeInt,
      ),
      prefixRewrite: pulumi.decodeOptionalInput(
        map['prefixRewrite'],
        pulumi.decodeString,
      ),
      responseCode: pulumi.decodeOptionalInput(
        map['responseCode'],
        pulumi.decodeString,
      ),
      stripQuery: pulumi.decodeOptionalInput(
        map['stripQuery'],
        pulumi.decodeBool,
      ),
    );
  }
}
