// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Fabric Controller services.
class const ControllerServicesResponse({
  /// The IPv4 Address space is optional, if the value is not defined at the time of NFC creation, then the default value 10.0.0.0/19 is considered. The IPV4 address subnet is an optional attribute.
  final pulumi.Input<List<String>?>? ipv4AddressSpaces,

  /// The IPv6 is not supported right now.
  final pulumi.Input<List<String>?>? ipv6AddressSpaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4AddressSpaces': ?ipv4AddressSpaces,
      'ipv6AddressSpaces': ?ipv6AddressSpaces,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4AddressSpaces: pulumi.decodeOptionalInput(
        map['ipv4AddressSpaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6AddressSpaces: pulumi.decodeOptionalInput(
        map['ipv6AddressSpaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
