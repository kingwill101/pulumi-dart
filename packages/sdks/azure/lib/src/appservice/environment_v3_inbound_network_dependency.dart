// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EnvironmentV3InboundNetworkDependency({
  /// A short description of the purpose of the network traffic.
  final pulumi.Input<String?>? description,

  /// A list of IP addresses that network traffic will originate from in CIDR notation.
  final pulumi.Input<List<String>?>? ipAddresses,

  /// The ports that network traffic will arrive to the App Service Environment V3 on.
  final pulumi.Input<List<String>?>? ports,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'ipAddresses': ?ipAddresses,
      'ports': ?ports,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
