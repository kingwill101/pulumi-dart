// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The PE network resource that is linked to this PE connection.
class const PrivateEndpointResource({
  /// The subnetId that the private endpoint is connected to.
  final pulumi.Input<String?>? subnetArmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'subnetArmId': ?subnetArmId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      subnetArmId: pulumi.decodeOptionalInput(
        map['subnetArmId'],
        pulumi.decodeString,
      ),
    );
  }
}
