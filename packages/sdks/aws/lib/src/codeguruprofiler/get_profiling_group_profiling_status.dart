// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_profiling_group_profiling_status_latest_aggregated_profile.dart';

class const GetProfilingGroupProfilingStatus({
  required final pulumi.Input<String> latestAgentOrchestratedAt,
  required final pulumi.Input<String> latestAgentProfileReportedAt,
  required final pulumi.Input<
    List<GetProfilingGroupProfilingStatusLatestAggregatedProfile>
  >
  latestAggregatedProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latestAgentOrchestratedAt': latestAgentOrchestratedAt,
      'latestAgentProfileReportedAt': latestAgentProfileReportedAt,
      'latestAggregatedProfiles':
          pulumi.Input.mapInputValue<
            List<GetProfilingGroupProfilingStatusLatestAggregatedProfile>,
            List<Map<String, dynamic>>
          >(
            latestAggregatedProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  GetProfilingGroupProfilingStatusLatestAggregatedProfile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latestAgentOrchestratedAt: pulumi.decodeInput(
        map['latestAgentOrchestratedAt'],
        pulumi.decodeString,
      ),
      latestAgentProfileReportedAt: pulumi.decodeInput(
        map['latestAgentProfileReportedAt'],
        pulumi.decodeString,
      ),
      latestAggregatedProfiles: pulumi.decodeInput(
        map['latestAggregatedProfiles'],
        (value) => pulumi.decodeObjectList(
          value,
          GetProfilingGroupProfilingStatusLatestAggregatedProfile.fromMap,
        ),
      ),
    );
  }
}
