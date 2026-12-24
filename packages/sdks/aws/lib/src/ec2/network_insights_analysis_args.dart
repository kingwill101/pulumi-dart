// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_network_insights_analysis_network_insights_analysis_args_doc}
/// The set of arguments for NetworkInsightsAnalysis.
/// {@endtemplate}
/// {@macro pulumi_ec2_network_insights_analysis_network_insights_analysis_args_doc}
class const NetworkInsightsAnalysisArgs({
  /// A list of ARNs for resources the path must traverse.
  final pulumi.Input<List<String>?>? filterInArns,

  /// ID of the Network Insights Path to run an analysis on.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> networkInsightsPathId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// If enabled, the resource will wait for the Network Insights Analysis status to change to `succeeded` or `failed`. Setting this to `false` will skip the process. Default: `true`.
  final pulumi.Input<bool?>? waitForCompletion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterInArns': ?filterInArns,
      'networkInsightsPathId': networkInsightsPathId,
      'region': ?region,
      'tags': ?tags,
      'waitForCompletion': ?waitForCompletion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterInArns: pulumi.decodeOptionalInput(
        map['filterInArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkInsightsPathId: pulumi.decodeInput(
        map['networkInsightsPathId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      waitForCompletion: pulumi.decodeOptionalInput(
        map['waitForCompletion'],
        pulumi.decodeBool,
      ),
    );
  }
}
