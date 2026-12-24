// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The private IP addresses/IP ranges to which traffic will not be SNAT.
class const FirewallPolicySNATResponse({
  /// The operation mode for automatically learning private ranges to not be SNAT
  final pulumi.Input<String?>? autoLearnPrivateRanges,

  /// List of private IP addresses/IP address ranges to not be SNAT.
  final pulumi.Input<List<String>?>? privateRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoLearnPrivateRanges': ?autoLearnPrivateRanges,
      'privateRanges': ?privateRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoLearnPrivateRanges: pulumi.decodeOptionalInput(
        map['autoLearnPrivateRanges'],
        pulumi.decodeString,
      ),
      privateRanges: pulumi.decodeOptionalInput(
        map['privateRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
