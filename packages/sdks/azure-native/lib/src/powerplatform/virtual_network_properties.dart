// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_properties.dart';

/// Settings concerning the virtual network.
class const VirtualNetworkProperties({
  /// Uri of the virtual network.
  final pulumi.Input<String?>? id,

  /// Properties of a subnet.
  final pulumi.Input<SubnetProperties?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetProperties,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetProperties.fromMap,
      ),
    );
  }
}
