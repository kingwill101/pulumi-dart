// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionNetworkPolicyTrafficClassificationRuleAction({
  /// DSCP mode. When set to AUTO, the DSCP value will be picked automatically based on selected trafficClass. Otherwise,dscpValue needs to be explicitly specified.
  /// Possible values are: `AUTO`, `CUSTOM`.
  final pulumi.Input<String?>? dscpMode,

  /// Custom DSCP value from 0-63 range.
  final pulumi.Input<int?>? dscpValue,

  /// The traffic class that should be applied to the matching packet.
  /// Possible values are: `TC1`, `TC2`, `TC3`, `TC4`, `TC5`, `TC6`.
  final pulumi.Input<String?>? trafficClass,

  /// Always applyTrafficClassification for Traffic Classification Rules.
  /// Default value is `applyTrafficClassification`.
  /// Possible values are: `applyTrafficClassification`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dscpMode': ?dscpMode,
      'dscpValue': ?dscpValue,
      'trafficClass': ?trafficClass,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dscpMode: pulumi.decodeOptionalInput(
        map['dscpMode'],
        pulumi.decodeString,
      ),
      dscpValue: pulumi.decodeOptionalInput(map['dscpValue'], pulumi.decodeInt),
      trafficClass: pulumi.decodeOptionalInput(
        map['trafficClass'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
