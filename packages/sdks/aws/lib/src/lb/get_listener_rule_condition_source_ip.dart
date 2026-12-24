// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListenerRuleConditionSourceIp({
  /// IP address type for Network Load Balancers.
  required final pulumi.Input<String> ipAddressType,

  /// Set of source IP addresses in CIDR format for Application Load Balancers
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ipAddressType': ipAddressType, 'values': values};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddressType: pulumi.decodeInput(
        map['ipAddressType'],
        pulumi.decodeString,
      ),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
