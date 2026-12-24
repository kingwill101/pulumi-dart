// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties that define a Azure Arc PrivateLinkScope resource.
class const HybridComputePrivateLinkScopeProperties({
  /// Indicates whether machines associated with the private link scope can also use public Azure Arc service endpoints.
  final pulumi.Input<dynamic>? publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'publicNetworkAccess': ?publicNetworkAccess};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        (value) => value,
      ),
    );
  }
}
