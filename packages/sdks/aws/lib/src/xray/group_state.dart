// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_insights_configuration.dart';

/// Input properties used for looking up and filtering Group resources.
class const GroupState({
  /// ARN of the Group.
  final pulumi.Input<String?>? arn,

  /// Filter expression defining criteria by which to group traces. More info can be found in official [docs](https://docs.aws.amazon.com/xray/latest/devguide/xray-console-filters.html).
  final pulumi.Input<String?>? filterExpression,

  /// Name of the group.
  final pulumi.Input<String?>? groupName,

  /// Configuration options for enabling insights.
  final pulumi.Input<GroupInsightsConfiguration?>? insightsConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'filterExpression': ?filterExpression,
      'groupName': ?groupName,
      'insightsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupInsightsConfiguration,
            Map<String, dynamic>
          >(insightsConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      filterExpression: pulumi.decodeOptionalInput(
        map['filterExpression'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      insightsConfiguration: pulumi.decodeOptionalObjectInput(
        map['insightsConfiguration'],
        GroupInsightsConfiguration.fromMap,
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
