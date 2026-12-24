// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExternalAccessRuleSourceIpRange({
  /// A single IP address.
  required final pulumi.Input<String> ipAddress,

  /// An IP address range in the CIDR format.
  required final pulumi.Input<String> ipAddressRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'ipAddressRange': ipAddressRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ipAddressRange: pulumi.decodeInput(
        map['ipAddressRange'],
        pulumi.decodeString,
      ),
    );
  }
}
