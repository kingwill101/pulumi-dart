// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceSourceEthernetIp({
  /// Specifies the IP address assigned to the interface.
  required final pulumi.Input<String> address,

  /// Defines the address family (IPv4 or IPv6) for the interface's IP configuration.
  final pulumi.Input<String?>? family,

  /// Sets the peer IP address for communication over the interface.
  final pulumi.Input<String?>? peer,

  /// Configures the prefix length for the IP address subnet.
  final pulumi.Input<double?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'family': ?family,
      'peer': ?peer,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      peer: pulumi.decodeOptionalInput(map['peer'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeNumber),
    );
  }
}
