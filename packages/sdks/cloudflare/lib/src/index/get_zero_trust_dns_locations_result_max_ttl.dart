// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDnsLocationsResultMaxTtl({
  /// `inherit` uses the account `maxTtlSecs`. `override` uses this location's `ttlSecs`. `disabled` leaves returned TTLs unchanged.
  /// Available values: "inherit", "override", "disabled".
  required final pulumi.Input<String> mode,

  /// Location-specific cap on DNS response TTLs, in seconds. Required when `mode` is `override`. Must be omitted when `mode` is `inherit` or `disabled`.
  required final pulumi.Input<int> ttlSecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'mode': mode, 'ttlSecs': ttlSecs};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      ttlSecs: pulumi.decodeInput(map['ttlSecs'], pulumi.decodeInt),
    );
  }
}
