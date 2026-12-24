// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SubnetDhcpAddressRange({
  /// (Output)
  /// The first IP address of the range.
  final pulumi.Input<String?>? firstAddress,

  /// (Output)
  /// The last IP address of the range.
  final pulumi.Input<String?>? lastAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'firstAddress': ?firstAddress,
      'lastAddress': ?lastAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      firstAddress: pulumi.decodeOptionalInput(
        map['firstAddress'],
        pulumi.decodeString,
      ),
      lastAddress: pulumi.decodeOptionalInput(
        map['lastAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
