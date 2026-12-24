// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HttpRouteRuleActionUrlRewrite({
  /// Prior to forwarding the request to the selected destination, the requests host header is replaced by this value.
  final pulumi.Input<String?>? hostRewrite,

  /// Prior to forwarding the request to the selected destination, the matching portion of the requests path is replaced by this value.
  final pulumi.Input<String?>? pathPrefixRewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostRewrite': ?hostRewrite,
      'pathPrefixRewrite': ?pathPrefixRewrite,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostRewrite: pulumi.decodeOptionalInput(
        map['hostRewrite'],
        pulumi.decodeString,
      ),
      pathPrefixRewrite: pulumi.decodeOptionalInput(
        map['pathPrefixRewrite'],
        pulumi.decodeString,
      ),
    );
  }
}
