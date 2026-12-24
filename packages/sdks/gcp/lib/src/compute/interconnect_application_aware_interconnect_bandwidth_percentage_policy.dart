// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_application_aware_interconnect_bandwidth_percentage_policy_bandwidth_percentage.dart';

class const InterconnectApplicationAwareInterconnectBandwidthPercentagePolicy({
  /// Specify bandwidth percentages for various traffic classes for queuing
  /// type Bandwidth Percent.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      InterconnectApplicationAwareInterconnectBandwidthPercentagePolicyBandwidthPercentage
    >?
  >?
  bandwidthPercentages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthPercentages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              InterconnectApplicationAwareInterconnectBandwidthPercentagePolicyBandwidthPercentage
            >,
            List<Map<String, dynamic>>
          >(
            bandwidthPercentages,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectApplicationAwareInterconnectBandwidthPercentagePolicyBandwidthPercentage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthPercentages: pulumi.decodeOptionalInput(
        map['bandwidthPercentages'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectApplicationAwareInterconnectBandwidthPercentagePolicyBandwidthPercentage
              .fromMap,
        ),
      ),
    );
  }
}
