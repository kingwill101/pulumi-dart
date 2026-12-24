// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceVds({
  /// Sets the connection identifier for connecting the network interface to the vDS.
  final pulumi.Input<double?>? connectionId,

  /// Defines the port group identifier for the vDS used by the network interface.
  final pulumi.Input<String?>? portGroupId,

  /// Specifies the port ID within the vDS configuration for the network interface.
  final pulumi.Input<double?>? portId,

  /// Configures the switch ID for the vDS associated with the network interface.
  required final pulumi.Input<String> switchId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': ?connectionId,
      'portGroupId': ?portGroupId,
      'portId': ?portId,
      'switchId': switchId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeNumber,
      ),
      portGroupId: pulumi.decodeOptionalInput(
        map['portGroupId'],
        pulumi.decodeString,
      ),
      portId: pulumi.decodeOptionalInput(map['portId'], pulumi.decodeNumber),
      switchId: pulumi.decodeInput(map['switchId'], pulumi.decodeString),
    );
  }
}
