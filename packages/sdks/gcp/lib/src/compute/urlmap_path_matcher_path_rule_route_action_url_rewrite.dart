// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const URLMapPathMatcherPathRuleRouteActionUrlRewrite({
  /// Prior to forwarding the request to the selected service, the request's host header is replaced
  /// with contents of hostRewrite.
  /// The value must be between 1 and 255 characters.
  final pulumi.Input<String?>? hostRewrite,

  /// Prior to forwarding the request to the selected backend service, the matching portion of the
  /// request's path is replaced by pathPrefixRewrite.
  /// The value must be between 1 and 1024 characters.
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
