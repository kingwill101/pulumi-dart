// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_insights_configuration.dart';

/// {@template pulumi_xray_group_group_args_doc}
/// The set of arguments for Group.
/// {@endtemplate}
/// {@macro pulumi_xray_group_group_args_doc}
class const GroupArgs({
  /// Filter expression defining criteria by which to group traces. More info can be found in official [docs](https://docs.aws.amazon.com/xray/latest/devguide/xray-console-filters.html).
  required final pulumi.Input<String> filterExpression,

  /// Name of the group.
  required final pulumi.Input<String> groupName,

  /// Configuration options for enabling insights.
  final pulumi.Input<GroupInsightsConfiguration?>? insightsConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterExpression': filterExpression,
      'groupName': groupName,
      'insightsConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GroupInsightsConfiguration,
            Map<String, dynamic>
          >(insightsConfiguration, (value) => value.toMap()),
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterExpression: pulumi.decodeInput(
        map['filterExpression'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      insightsConfiguration: pulumi.decodeOptionalObjectInput(
        map['insightsConfiguration'],
        GroupInsightsConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
