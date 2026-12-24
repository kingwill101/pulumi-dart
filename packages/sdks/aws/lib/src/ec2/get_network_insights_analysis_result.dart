// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_insights_analysis_alternate_path_hint.dart';
import 'get_network_insights_analysis_explanation.dart';
import 'get_network_insights_analysis_filter.dart';
import 'get_network_insights_analysis_forward_path_component.dart';
import 'get_network_insights_analysis_return_path_component.dart';

/// Result data returned by getNetworkInsightsAnalysis.
class const GetNetworkInsightsAnalysisResult({
  /// Potential intermediate components of a feasible path.
  final List<GetNetworkInsightsAnalysisAlternatePathHint>? alternatePathHints,

  /// ARN of the selected Network Insights Analysis.
  final String? arn,

  /// Explanation codes for an unreachable path.
  final List<GetNetworkInsightsAnalysisExplanation>? explanations,

  /// ARNs of the AWS resources that the path must traverse.
  final List<String>? filterInArns,
  final List<GetNetworkInsightsAnalysisFilter>? filters,

  /// The components in the path from source to destination.
  final List<GetNetworkInsightsAnalysisForwardPathComponent>?
  forwardPathComponents,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? networkInsightsAnalysisId,

  /// The ID of the path.
  final String? networkInsightsPathId,

  /// Set to `true` if the destination was reachable.
  final bool? pathFound,
  final String? region,

  /// The components in the path from destination to source.
  final List<GetNetworkInsightsAnalysisReturnPathComponent>?
  returnPathComponents,

  /// Date/time the analysis was started.
  final String? startDate,

  /// Status of the analysis. `succeeded` means the analysis was completed, not that a path was found, for that see `pathFound`.
  final String? status,

  /// Message to provide more context when the `status` is `failed`.
  final String? statusMessage,
  final Map<String, String>? tags,

  /// Warning message.
  final String? warningMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alternatePathHints': ?switch (alternatePathHints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInsightsAnalysisAlternatePathHint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'arn': ?arn,
      'explanations': ?switch (explanations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInsightsAnalysisExplanation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'filterInArns': ?filterInArns,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInsightsAnalysisFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'forwardPathComponents': ?switch (forwardPathComponents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInsightsAnalysisForwardPathComponent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'networkInsightsAnalysisId': ?networkInsightsAnalysisId,
      'networkInsightsPathId': ?networkInsightsPathId,
      'pathFound': ?pathFound,
      'region': ?region,
      'returnPathComponents': ?switch (returnPathComponents) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkInsightsAnalysisReturnPathComponent,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'startDate': ?startDate,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'tags': ?tags,
      'warningMessage': ?warningMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alternatePathHints: pulumi.decodeOptional(
        map['alternatePathHints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisAlternatePathHint.fromMap,
        ),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      explanations: pulumi.decodeOptional(
        map['explanations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisExplanation.fromMap,
        ),
      ),
      filterInArns: pulumi.decodeOptional(
        map['filterInArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisFilter.fromMap,
        ),
      ),
      forwardPathComponents: pulumi.decodeOptional(
        map['forwardPathComponents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisForwardPathComponent.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      networkInsightsAnalysisId: pulumi.decodeOptional(
        map['networkInsightsAnalysisId'],
        pulumi.decodeString,
      ),
      networkInsightsPathId: pulumi.decodeOptional(
        map['networkInsightsPathId'],
        pulumi.decodeString,
      ),
      pathFound: pulumi.decodeOptional(map['pathFound'], pulumi.decodeBool),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      returnPathComponents: pulumi.decodeOptional(
        map['returnPathComponents'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkInsightsAnalysisReturnPathComponent.fromMap,
        ),
      ),
      startDate: pulumi.decodeOptional(map['startDate'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      warningMessage: pulumi.decodeOptional(
        map['warningMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
