// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RiskConfigurationRiskExceptionConfiguration({
  /// Overrides the risk decision to always block the pre-authentication requests.
  /// The IP range is in CIDR notation, a compact representation of an IP address and its routing prefix.
  /// Can contain a maximum of 200 items.
  final pulumi.Input<List<String>?>? blockedIpRangeLists,

  /// Risk detection isn't performed on the IP addresses in this range list.
  /// The IP range is in CIDR notation.
  /// Can contain a maximum of 200 items.
  final pulumi.Input<List<String>?>? skippedIpRangeLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blockedIpRangeLists': ?blockedIpRangeLists,
      'skippedIpRangeLists': ?skippedIpRangeLists,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blockedIpRangeLists: pulumi.decodeOptionalInput(
        map['blockedIpRangeLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      skippedIpRangeLists: pulumi.decodeOptionalInput(
        map['skippedIpRangeLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
