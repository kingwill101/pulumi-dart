// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RoutingVPC contains information about the VPC networks associated with the spokes of a Network Connectivity Center hub.
class const RoutingVPC({
  /// The URI of the VPC network.
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uri': ?uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
