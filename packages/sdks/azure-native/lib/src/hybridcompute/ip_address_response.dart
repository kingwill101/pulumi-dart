// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subnet_response.dart';

/// Describes properties of the IP address.
class const IpAddressResponse({
  /// Represents the IP Address.
  final pulumi.Input<String?>? address,

  /// Represents the Ip Address Version.
  final pulumi.Input<String?>? ipAddressVersion,

  /// The subnet to which this IP address belongs.
  required final pulumi.Input<SubnetResponse> subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'ipAddressVersion': ?ipAddressVersion,
      'subnet':
          pulumi.Input.mapInputValue<SubnetResponse, Map<String, dynamic>>(
            subnet,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      ipAddressVersion: pulumi.decodeOptionalInput(
        map['ipAddressVersion'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeObjectInput(map['subnet'], SubnetResponse.fromMap),
    );
  }
}
