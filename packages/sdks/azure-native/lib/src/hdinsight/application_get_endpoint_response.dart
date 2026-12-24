// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets the application SSH endpoint
class const ApplicationGetEndpointResponse({
  /// The destination port to connect to.
  final pulumi.Input<int?>? destinationPort,

  /// The location of the endpoint.
  final pulumi.Input<String?>? location,

  /// The private ip address of the endpoint.
  final pulumi.Input<String?>? privateIPAddress,

  /// The public port to connect to.
  final pulumi.Input<int?>? publicPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPort': ?destinationPort,
      'location': ?location,
      'privateIPAddress': ?privateIPAddress,
      'publicPort': ?publicPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPort: pulumi.decodeOptionalInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateIPAddress: pulumi.decodeOptionalInput(
        map['privateIPAddress'],
        pulumi.decodeString,
      ),
      publicPort: pulumi.decodeOptionalInput(
        map['publicPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
