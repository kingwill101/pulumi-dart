// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetRegionBackendServiceHaPolicyLeaderNetworkEndpoint({
  /// The name of the VM instance of the leader network endpoint. The instance must
  /// already be attached to the NEG specified in the haPolicy.leader.backendGroup.
  required final pulumi.Input<String> instance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'instance': instance};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
    );
  }
}
