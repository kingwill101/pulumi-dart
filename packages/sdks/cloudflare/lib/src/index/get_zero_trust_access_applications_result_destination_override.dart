// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustAccessApplicationsResultDestinationOverride({
  /// The behavior to apply to matching requests.
  /// Available value: "public".
  required final pulumi.Input<String> behavior,

  /// The request path pattern to match. Wildcards (`*`) are supported, but each path segment may have at most one wildcard. Unlike the `uri` in public destinations, override path patterns do not implicitly cover subpaths; to do that, use a wildcard.
  required final pulumi.Input<String> pathPattern,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'behavior': behavior, 'pathPattern': pathPattern};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeInput(map['behavior'], pulumi.decodeString),
      pathPattern: pulumi.decodeInput(map['pathPattern'], pulumi.decodeString),
    );
  }
}
