// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InterconnectApplicationAwareInterconnectBandwidthPercentagePolicyBandwidthPercentage({
  /// Bandwidth percentage for a specific traffic class.
  final pulumi.Input<int?>? percentage,

  /// Enum representing the various traffic classes offered by AAI.
  /// Default value is `TC_UNSPECIFIED`.
  /// Possible values are: `TC_UNSPECIFIED`, `TC1`, `TC2`, `TC3`, `TC4`, `TC5`, `TC6`.
  final pulumi.Input<String?>? trafficClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'percentage': ?percentage,
      'trafficClass': ?trafficClass,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      percentage: pulumi.decodeOptionalInput(
        map['percentage'],
        pulumi.decodeInt,
      ),
      trafficClass: pulumi.decodeOptionalInput(
        map['trafficClass'],
        pulumi.decodeString,
      ),
    );
  }
}
