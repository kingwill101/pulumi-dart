// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'interconnect_application_aware_interconnect_bandwidth_percentage_policy.dart';
import 'interconnect_application_aware_interconnect_shape_average_percentage.dart';

class const InterconnectApplicationAwareInterconnect({
  /// Bandwidth Percentage policy allows you to have granular control over how your Interconnect
  /// bandwidth is utilized among your workloads mapping to different traffic classes.
  /// Structure is documented below.
  final pulumi.Input<
    InterconnectApplicationAwareInterconnectBandwidthPercentagePolicy?
  >?
  bandwidthPercentagePolicy,

  /// A description for the AAI profile on this interconnect.
  final pulumi.Input<String?>? profileDescription,

  /// Optional field to specify a list of shape average percentages to be
  /// applied in conjunction with StrictPriorityPolicy or BandwidthPercentagePolicy
  /// Structure is documented below.
  final pulumi.Input<
    List<InterconnectApplicationAwareInterconnectShapeAveragePercentage>?
  >?
  shapeAveragePercentages,

  /// Specify configuration for StrictPriorityPolicy.
  final pulumi.Input<Map<String, dynamic>?>? strictPriorityPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidthPercentagePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            InterconnectApplicationAwareInterconnectBandwidthPercentagePolicy,
            Map<String, dynamic>
          >(bandwidthPercentagePolicy, (value) => value.toMap()),
      'profileDescription': ?profileDescription,
      'shapeAveragePercentages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              InterconnectApplicationAwareInterconnectShapeAveragePercentage
            >,
            List<Map<String, dynamic>>
          >(
            shapeAveragePercentages,
            (value) =>
                pulumi.Input.encodeList<
                  InterconnectApplicationAwareInterconnectShapeAveragePercentage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'strictPriorityPolicy': ?strictPriorityPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidthPercentagePolicy: pulumi.decodeOptionalObjectInput(
        map['bandwidthPercentagePolicy'],
        InterconnectApplicationAwareInterconnectBandwidthPercentagePolicy
            .fromMap,
      ),
      profileDescription: pulumi.decodeOptionalInput(
        map['profileDescription'],
        pulumi.decodeString,
      ),
      shapeAveragePercentages: pulumi.decodeOptionalInput(
        map['shapeAveragePercentages'],
        (value) => pulumi.decodeObjectList(
          value,
          InterconnectApplicationAwareInterconnectShapeAveragePercentage
              .fromMap,
        ),
      ),
      strictPriorityPolicy: pulumi.decodeOptionalInput(
        map['strictPriorityPolicy'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
