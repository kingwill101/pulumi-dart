// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_analysis_alternate_path_hint.dart';
import 'network_insights_analysis_explanation.dart';
import 'network_insights_analysis_forward_path_component.dart';
import 'network_insights_analysis_return_path_component.dart';

/// Input properties used for looking up and filtering NetworkInsightsAnalysis resources.
class const NetworkInsightsAnalysisState({
  /// Potential intermediate components of a feasible path. Described below.
  final pulumi.Input<List<NetworkInsightsAnalysisAlternatePathHint>?>?
  alternatePathHints,

  /// ARN of the Network Insights Analysis.
  final pulumi.Input<String?>? arn,

  /// Explanation codes for an unreachable path. See the [AWS documentation](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_Explanation.html) for details.
  final pulumi.Input<List<NetworkInsightsAnalysisExplanation>?>? explanations,

  /// A list of ARNs for resources the path must traverse.
  final pulumi.Input<List<String>?>? filterInArns,

  /// The components in the path from source to destination. See the [AWS documentation](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_PathComponent.html) for details.
  final pulumi.Input<List<NetworkInsightsAnalysisForwardPathComponent>?>?
  forwardPathComponents,

  /// ID of the Network Insights Path to run an analysis on.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? networkInsightsPathId,

  /// Set to `true` if the destination was reachable.
  final pulumi.Input<bool?>? pathFound,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The components in the path from destination to source. See the [AWS documentation](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_PathComponent.html) for details.
  final pulumi.Input<List<NetworkInsightsAnalysisReturnPathComponent>?>?
  returnPathComponents,

  /// The date/time the analysis was started.
  final pulumi.Input<String?>? startDate,

  /// The status of the analysis. `succeeded` means the analysis was completed, not that a path was found, for that see `pathFound`.
  final pulumi.Input<String?>? status,

  /// A message to provide more context when the `status` is `failed`.
  final pulumi.Input<String?>? statusMessage,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// If enabled, the resource will wait for the Network Insights Analysis status to change to `succeeded` or `failed`. Setting this to `false` will skip the process. Default: `true`.
  final pulumi.Input<bool?>? waitForCompletion,

  /// The warning message.
  final pulumi.Input<String?>? warningMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternatePathHints':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisAlternatePathHint>,
            List<Map<String, dynamic>>
          >(
            alternatePathHints,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisAlternatePathHint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'explanations':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisExplanation>,
            List<Map<String, dynamic>>
          >(
            explanations,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisExplanation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filterInArns': ?filterInArns,
      'forwardPathComponents':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisForwardPathComponent>,
            List<Map<String, dynamic>>
          >(
            forwardPathComponents,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisForwardPathComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkInsightsPathId': ?networkInsightsPathId,
      'pathFound': ?pathFound,
      'region': ?region,
      'returnPathComponents':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAnalysisReturnPathComponent>,
            List<Map<String, dynamic>>
          >(
            returnPathComponents,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAnalysisReturnPathComponent,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startDate': ?startDate,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'waitForCompletion': ?waitForCompletion,
      'warningMessage': ?warningMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternatePathHints: pulumi.decodeOptionalInput(
        map['alternatePathHints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisAlternatePathHint.fromMap,
        ),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      explanations: pulumi.decodeOptionalInput(
        map['explanations'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisExplanation.fromMap,
        ),
      ),
      filterInArns: pulumi.decodeOptionalInput(
        map['filterInArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      forwardPathComponents: pulumi.decodeOptionalInput(
        map['forwardPathComponents'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisForwardPathComponent.fromMap,
        ),
      ),
      networkInsightsPathId: pulumi.decodeOptionalInput(
        map['networkInsightsPathId'],
        pulumi.decodeString,
      ),
      pathFound: pulumi.decodeOptionalInput(
        map['pathFound'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      returnPathComponents: pulumi.decodeOptionalInput(
        map['returnPathComponents'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAnalysisReturnPathComponent.fromMap,
        ),
      ),
      startDate: pulumi.decodeOptionalInput(
        map['startDate'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      waitForCompletion: pulumi.decodeOptionalInput(
        map['waitForCompletion'],
        pulumi.decodeBool,
      ),
      warningMessage: pulumi.decodeOptionalInput(
        map['warningMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
