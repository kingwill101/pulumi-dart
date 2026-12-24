// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExternalAccessRuleSourceIpRange({
  /// A single IP address.
  final pulumi.Input<String?>? ipAddress,

  /// An IP address range in the CIDR format.
  final pulumi.Input<String?>? ipAddressRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'ipAddressRange': ?ipAddressRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      ipAddressRange: pulumi.decodeOptionalInput(
        map['ipAddressRange'],
        pulumi.decodeString,
      ),
    );
  }
}
