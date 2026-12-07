// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ZeroTrustAccessApplicationDestinationOverride {
  /// The behavior to apply to matching requests.
  /// Available value: "public".
  final pulumi.Input<String> behavior;
  /// The request path pattern to match. Wildcards (`*`) are supported, but each path segment may have at most one wildcard. Unlike the `uri` in public destinations, override path patterns do not implicitly cover subpaths; to do that, use a wildcard.
  final pulumi.Input<String> pathPattern;

  /// Creates a new [ZeroTrustAccessApplicationDestinationOverride].
  /// [behavior] The behavior to apply to matching requests.
  /// [pathPattern] The request path pattern to match. Wildcards (`*`) are supported, but each path segment may have at most one wildcard. Unlike the `uri` in public destinations, override path patterns do not implicitly cover subpaths; to do that, use a wildcard.
  const ZeroTrustAccessApplicationDestinationOverride({
    required this.behavior,
    required this.pathPattern,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': behavior,
      'pathPattern': pathPattern,
    };
  }

  factory ZeroTrustAccessApplicationDestinationOverride.fromMap(Map<String, dynamic> map) {
    return ZeroTrustAccessApplicationDestinationOverride(
      behavior: pulumi.Input.fromValue(map['behavior'] as String),
      pathPattern: pulumi.Input.fromValue(map['pathPattern'] as String),
    );
  }
}
