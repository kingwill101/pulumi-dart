// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Virtual Network Profile
class const VirtualNetworkProfileResponse({
  /// Subnet ID used for computes in workspace
  final pulumi.Input<String?>? computeSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'computeSubnetId': ?computeSubnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeSubnetId: pulumi.decodeOptionalInput(
        map['computeSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
