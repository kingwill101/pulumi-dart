// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of InstanceIpv6Address
class const InstanceIpv6AddressEc2NetworkInterfaceResponse({
  /// Property ipv6Address
  final pulumi.Input<String?>? ipv6Address,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipv6Address': ?ipv6Address};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv6Address: pulumi.decodeOptionalInput(
        map['ipv6Address'],
        pulumi.decodeString,
      ),
    );
  }
}
