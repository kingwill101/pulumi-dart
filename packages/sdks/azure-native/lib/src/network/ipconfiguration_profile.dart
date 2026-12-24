// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet.dart';

/// IP configuration profile child resource.
class const IPConfigurationProfile({
  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The reference to the subnet resource to create a container network interface ip configuration.
  final pulumi.Input<Subnet?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<Subnet, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subnet: pulumi.decodeOptionalObjectInput(map['subnet'], Subnet.fromMap),
    );
  }
}
