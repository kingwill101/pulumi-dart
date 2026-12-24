// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_type.dart';

/// Configuration for a VPC subnet spec.
class const ResolvedSubnetSpec({
  /// An optional list of CIDR blocks to assign to the subnet spec for each AZ. If specified, the count must match the number of AZs being used for the VPC, and must also be specified for all other subnet specs.
  final pulumi.Input<List<String>?>? cidrBlocks,

  /// The netmask for the subnet's CIDR block. This is optional, the default value is inferred from the `cidrMask`, `cidrBlocks` or based on an even distribution of available space from the VPC's CIDR block after being divided evenly by availability zone.
  final pulumi.Input<int?>? cidrMask,

  /// The subnet's name. Will be templated upon creation.
  final pulumi.Input<String?>? name,

  /// Optional size of the subnet's CIDR block - the number of hosts. This value must be a power of 2 (e.g. 256, 512, 1024, etc.). This is optional, the default value is inferred from the `cidrMask`, `cidrBlocks` or based on an even distribution of available space from the VPC's CIDR block after being divided evenly by availability zone.
  final pulumi.Input<int?>? size,

  /// The type of subnet.
  required final pulumi.Input<SubnetType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cidrBlocks': ?cidrBlocks,
      'cidrMask': ?cidrMask,
      'name': ?name,
      'size': ?size,
      'type': pulumi.Input.mapInputValue<SubnetType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cidrBlocks: pulumi.decodeOptionalInput(
        map['cidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cidrMask: pulumi.decodeOptionalInput(map['cidrMask'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      type: pulumi.decodeEnumInput(map['type'], SubnetType.fromValue),
    );
  }
}
