// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LoadBalancerRuleOverridesLocationStrategy({
  /// Determines the authoritative location when ECS is not preferred, does not exist in the request, or its GeoIP lookup is unsuccessful.
  final pulumi.Input<String?>? mode,

  /// Whether the EDNS Client Subnet (ECS) GeoIP should be preferred as the authoritative location.
  final pulumi.Input<String?>? preferEcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': ?mode, 'preferEcs': ?preferEcs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      preferEcs: pulumi.decodeOptionalInput(
        map['preferEcs'],
        pulumi.decodeString,
      ),
    );
  }
}
