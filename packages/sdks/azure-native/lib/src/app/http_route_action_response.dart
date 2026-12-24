// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Action to perform once matching of routes is done
class const HttpRouteActionResponse({
  /// Rewrite prefix, default is no rewrites
  final pulumi.Input<String?>? prefixRewrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prefixRewrite': ?prefixRewrite};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prefixRewrite: pulumi.decodeOptionalInput(
        map['prefixRewrite'],
        pulumi.decodeString,
      ),
    );
  }
}
