// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationGatewayRewriteRuleSetRewriteRuleUrl({
  /// The components used to rewrite the URL. Possible values are `pathOnly` and `queryStringOnly` to limit the rewrite to the URL Path or URL Query String only.
  ///
  /// &gt; **Note:** One or both of `path` and `queryString` must be specified. If one of these is not specified, it means the value will be empty. If you only want to rewrite `path` or `queryString`, use `components`.
  final pulumi.Input<String?>? components,

  /// The URL path to rewrite.
  final pulumi.Input<String?>? path,

  /// The query string to rewrite.
  final pulumi.Input<String?>? queryString,

  /// Whether the URL path map should be reevaluated after this rewrite has been applied. [More info on rewrite configuration](https://docs.microsoft.com/azure/application-gateway/rewrite-http-headers-url#rewrite-configuration)
  final pulumi.Input<bool?>? reroute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'components': ?components,
      'path': ?path,
      'queryString': ?queryString,
      'reroute': ?reroute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      components: pulumi.decodeOptionalInput(
        map['components'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      queryString: pulumi.decodeOptionalInput(
        map['queryString'],
        pulumi.decodeString,
      ),
      reroute: pulumi.decodeOptionalInput(map['reroute'], pulumi.decodeBool),
    );
  }
}
