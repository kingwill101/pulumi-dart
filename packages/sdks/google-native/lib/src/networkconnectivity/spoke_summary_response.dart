// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'spoke_state_count_response.dart';
import 'spoke_state_reason_count_response.dart';
import 'spoke_type_count_response.dart';

/// Summarizes information about the spokes associated with a hub. The summary includes a count of spokes according to type and according to state. If any spokes are inactive, the summary also lists the reasons they are inactive, including a count for each reason.
class const SpokeSummaryResponse({
  /// Counts the number of spokes that are in each state and associated with a given hub.
  required final pulumi.Input<List<SpokeStateCountResponse>> spokeStateCounts,

  /// Counts the number of spokes that are inactive for each possible reason and associated with a given hub.
  required final pulumi.Input<List<SpokeStateReasonCountResponse>>
  spokeStateReasonCounts,

  /// Counts the number of spokes of each type that are associated with a specific hub.
  required final pulumi.Input<List<SpokeTypeCountResponse>> spokeTypeCounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'spokeStateCounts':
          pulumi.Input.mapInputValue<
            List<SpokeStateCountResponse>,
            List<Map<String, dynamic>>
          >(
            spokeStateCounts,
            (value) =>
                pulumi.Input.encodeList<
                  SpokeStateCountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spokeStateReasonCounts':
          pulumi.Input.mapInputValue<
            List<SpokeStateReasonCountResponse>,
            List<Map<String, dynamic>>
          >(
            spokeStateReasonCounts,
            (value) =>
                pulumi.Input.encodeList<
                  SpokeStateReasonCountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'spokeTypeCounts':
          pulumi.Input.mapInputValue<
            List<SpokeTypeCountResponse>,
            List<Map<String, dynamic>>
          >(
            spokeTypeCounts,
            (value) =>
                pulumi.Input.encodeList<
                  SpokeTypeCountResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      spokeStateCounts: pulumi.decodeInput(
        map['spokeStateCounts'],
        (value) =>
            pulumi.decodeObjectList(value, SpokeStateCountResponse.fromMap),
      ),
      spokeStateReasonCounts: pulumi.decodeInput(
        map['spokeStateReasonCounts'],
        (value) => pulumi.decodeObjectList(
          value,
          SpokeStateReasonCountResponse.fromMap,
        ),
      ),
      spokeTypeCounts: pulumi.decodeInput(
        map['spokeTypeCounts'],
        (value) =>
            pulumi.decodeObjectList(value, SpokeTypeCountResponse.fromMap),
      ),
    );
  }
}
