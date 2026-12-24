// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPublicIpv4PoolPoolAddressRange({
  /// Number of addresses in the range.
  required final pulumi.Input<int> addressCount,

  /// Number of available addresses in the range.
  required final pulumi.Input<int> availableAddressCount,

  /// First address in the range.
  required final pulumi.Input<String> firstAddress,

  /// Last address in the range.
  required final pulumi.Input<String> lastAddress,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressCount': addressCount,
      'availableAddressCount': availableAddressCount,
      'firstAddress': firstAddress,
      'lastAddress': lastAddress,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressCount: pulumi.decodeInput(map['addressCount'], pulumi.decodeInt),
      availableAddressCount: pulumi.decodeInput(
        map['availableAddressCount'],
        pulumi.decodeInt,
      ),
      firstAddress: pulumi.decodeInput(
        map['firstAddress'],
        pulumi.decodeString,
      ),
      lastAddress: pulumi.decodeInput(map['lastAddress'], pulumi.decodeString),
    );
  }
}
