// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSubnetDhcpAddressRange({
  /// The first IP address of the range.
  required final pulumi.Input<String> firstAddress,

  /// The last IP address of the range.
  required final pulumi.Input<String> lastAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firstAddress': firstAddress,
      'lastAddress': lastAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firstAddress: pulumi.decodeInput(
        map['firstAddress'],
        pulumi.decodeString,
      ),
      lastAddress: pulumi.decodeInput(map['lastAddress'], pulumi.decodeString),
    );
  }
}
