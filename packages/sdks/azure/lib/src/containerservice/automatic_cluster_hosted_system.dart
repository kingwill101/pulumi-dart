// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomaticClusterHostedSystem({
  /// The ID of the Subnet where the user nodes are hosted. Is required for bring your own networking
  required final pulumi.Input<String> nodeSubnetId,

  /// The ID of the Subnet where the system nodes are hosted. Changing this forces a new resource to be created. Is required for bring your own networking
  required final pulumi.Input<String> systemNodeSubnetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nodeSubnetId': nodeSubnetId,
      'systemNodeSubnetId': systemNodeSubnetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodeSubnetId: pulumi.decodeInput(
        map['nodeSubnetId'],
        pulumi.decodeString,
      ),
      systemNodeSubnetId: pulumi.decodeInput(
        map['systemNodeSubnetId'],
        pulumi.decodeString,
      ),
    );
  }
}
