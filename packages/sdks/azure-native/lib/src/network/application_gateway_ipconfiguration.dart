// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// IP configuration of an application gateway. Currently 1 public and 1 private IP configuration is allowed.
class const ApplicationGatewayIPConfiguration({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Name of the IP configuration that is unique within an Application Gateway.
  final pulumi.Input<String?>? name,

  /// Reference to the subnet resource. A subnet from where application gateway gets its private address.
  final pulumi.Input<SubResource?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        SubResource.fromMap,
      ),
    );
  }
}
