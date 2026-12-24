// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_control_project_intelligence_findings_finding_throttled_requests_spike_top_bucket_contribution_top_prefix.dart';

class const GetControlProjectIntelligenceFindingsFindingThrottledRequestsSpikeTopBucketContribution({
  /// A list of top prefixes contributing to the finding. Structure is documented below.
  required final pulumi.Input<
    List<
      GetControlProjectIntelligenceFindingsFindingThrottledRequestsSpikeTopBucketContributionTopPrefix
    >
  >
  topPrefixes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'topPrefixes':
          pulumi.Input.mapInputValue<
            List<
              GetControlProjectIntelligenceFindingsFindingThrottledRequestsSpikeTopBucketContributionTopPrefix
            >,
            List<Map<String, dynamic>>
          >(
            topPrefixes,
            (value) =>
                pulumi.Input.encodeList<
                  GetControlProjectIntelligenceFindingsFindingThrottledRequestsSpikeTopBucketContributionTopPrefix,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topPrefixes: pulumi.decodeInput(
        map['topPrefixes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetControlProjectIntelligenceFindingsFindingThrottledRequestsSpikeTopBucketContributionTopPrefix
              .fromMap,
        ),
      ),
    );
  }
}
