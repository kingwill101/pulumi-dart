// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_insights_access_scope_exclude_path.dart';
import 'network_insights_access_scope_match_path.dart';

/// Input properties used for looking up and filtering NetworkInsightsAccessScope resources.
class const NetworkInsightsAccessScopeState({
  /// ARN of the Network Insights Access Scope.
  final pulumi.Input<String?>? arn,

  /// Set of access scope path statements to exclude.
  /// See `excludePaths` below for details.
  final pulumi.Input<List<NetworkInsightsAccessScopeExcludePath>?>?
  excludePaths,

  /// Set of access scope path statements to match.
  /// At least one must be specified.
  /// See `matchPaths` below for details.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<NetworkInsightsAccessScopeMatchPath>?>? matchPaths,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
  /// Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to assign to the resource.
  /// If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'excludePaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAccessScopeExcludePath>,
            List<Map<String, dynamic>>
          >(
            excludePaths,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAccessScopeExcludePath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'matchPaths':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkInsightsAccessScopeMatchPath>,
            List<Map<String, dynamic>>
          >(
            matchPaths,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkInsightsAccessScopeMatchPath,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      excludePaths: pulumi.decodeOptionalInput(
        map['excludePaths'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAccessScopeExcludePath.fromMap,
        ),
      ),
      matchPaths: pulumi.decodeOptionalInput(
        map['matchPaths'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkInsightsAccessScopeMatchPath.fromMap,
        ),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
