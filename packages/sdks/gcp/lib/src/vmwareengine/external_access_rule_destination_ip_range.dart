// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExternalAccessRuleDestinationIpRange({
  /// The name of an `ExternalAddress` resource.
  final pulumi.Input<String?>? externalAddress,

  /// An IP address range in the CIDR format.
  final pulumi.Input<String?>? ipAddressRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalAddress': ?externalAddress,
      'ipAddressRange': ?ipAddressRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalAddress: pulumi.decodeOptionalInput(
        map['externalAddress'],
        pulumi.decodeString,
      ),
      ipAddressRange: pulumi.decodeOptionalInput(
        map['ipAddressRange'],
        pulumi.decodeString,
      ),
    );
  }
}
