// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The network interface definition.
class const NetworkInterface({
  /// Private Ip address of the interface
  final pulumi.Input<String?>? privateIpAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'privateIpAddress': ?privateIpAddress};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateIpAddress: pulumi.decodeOptionalInput(
        map['privateIpAddress'],
        pulumi.decodeString,
      ),
    );
  }
}
