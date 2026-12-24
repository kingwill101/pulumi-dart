// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'port.dart';

/// Configuration for public IP address sharing.
class const SubnetSharedPublicIpAddressConfiguration({
  /// Backend ports that virtual machines on this subnet are allowed to expose
  final pulumi.Input<List<Port>?>? allowedPorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<Port>,
            List<Map<String, dynamic>>
          >(
            allowedPorts,
            (value) => pulumi.Input.encodeList<Port, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedPorts: pulumi.decodeOptionalInput(
        map['allowedPorts'],
        (value) => pulumi.decodeObjectList(value, Port.fromMap),
      ),
    );
  }
}
