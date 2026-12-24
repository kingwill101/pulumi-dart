// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightFiltersResourceAwsEc2InstanceIpv6Address({
  /// A finding's CIDR value.
  required final pulumi.Input<String> cidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cidr': cidr};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(cidr: pulumi.decodeInput(map['cidr'], pulumi.decodeString));
  }
}
