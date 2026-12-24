// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Agent profile for the Fleet hub.
class const AgentProfileResponse({
  /// The ID of the subnet which the Fleet hub node will join on startup. If this is not specified, a vnet and subnet will be generated and used.
  final pulumi.Input<String?>? subnetId,

  /// The virtual machine size of the Fleet hub.
  final pulumi.Input<String?>? vmSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetId': ?subnetId, 'vmSize': ?vmSize};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      vmSize: pulumi.decodeOptionalInput(map['vmSize'], pulumi.decodeString),
    );
  }
}
