// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionBackendServiceHaPolicyLeaderNetworkEndpoint({
  /// The name of the VM instance of the leader network endpoint. The instance must
  /// already be attached to the NEG specified in the haPolicy.leader.backendGroup.
  final pulumi.Input<String?>? instance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instance': ?instance};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeOptionalInput(
        map['instance'],
        pulumi.decodeString,
      ),
    );
  }
}
