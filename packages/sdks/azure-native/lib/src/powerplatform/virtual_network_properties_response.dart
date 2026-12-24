// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_properties_response.dart';

/// Settings concerning the virtual network.
class const VirtualNetworkPropertiesResponse({
  /// Uri of the virtual network.
  final pulumi.Input<String?>? id,

  /// Properties of a subnet.
  final pulumi.Input<SubnetPropertiesResponse?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubnetPropertiesResponse,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubnetPropertiesResponse.fromMap,
      ),
    );
  }
}
