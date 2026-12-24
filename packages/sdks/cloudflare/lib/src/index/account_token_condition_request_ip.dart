// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AccountTokenConditionRequestIp({
  /// List of IPv4/IPv6 CIDR addresses.
  final pulumi.Input<List<String>?>? ins,

  /// List of IPv4/IPv6 CIDR addresses.
  final pulumi.Input<List<String>?>? notIns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ins': ?ins, 'notIns': ?notIns};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ins: pulumi.decodeOptionalInput(
        map['ins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notIns: pulumi.decodeOptionalInput(
        map['notIns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
