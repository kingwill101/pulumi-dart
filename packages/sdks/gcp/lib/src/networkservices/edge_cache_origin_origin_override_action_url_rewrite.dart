// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EdgeCacheOriginOriginOverrideActionUrlRewrite({
  /// Prior to forwarding the request to the selected
  /// origin, the request's host header is replaced with
  /// contents of the hostRewrite.
  /// This value must be between 1 and 255 characters.
  final pulumi.Input<String?>? hostRewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hostRewrite': ?hostRewrite};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostRewrite: pulumi.decodeOptionalInput(
        map['hostRewrite'],
        pulumi.decodeString,
      ),
    );
  }
}
