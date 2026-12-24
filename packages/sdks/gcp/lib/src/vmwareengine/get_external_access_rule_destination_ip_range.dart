// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExternalAccessRuleDestinationIpRange({
  /// The name of an 'ExternalAddress' resource.
  required final pulumi.Input<String> externalAddress,

  /// An IP address range in the CIDR format.
  required final pulumi.Input<String> ipAddressRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalAddress': externalAddress,
      'ipAddressRange': ipAddressRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalAddress: pulumi.decodeInput(
        map['externalAddress'],
        pulumi.decodeString,
      ),
      ipAddressRange: pulumi.decodeInput(
        map['ipAddressRange'],
        pulumi.decodeString,
      ),
    );
  }
}
