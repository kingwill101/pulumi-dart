// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Replica Set Definition
class const ReplicaSet({
  /// Virtual network location
  final pulumi.Input<String?>? location,

  /// The name of the virtual network that Domain Services will be deployed on. The id of the subnet that Domain Services will be deployed on. /virtualNetwork/vnetName/subnets/subnetName.
  final pulumi.Input<String?>? subnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'location': ?location, 'subnetId': ?subnetId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
